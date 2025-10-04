import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fursan_travel_app/app/service_locator/00_service_locator.dart';
import 'package:fursan_travel_app/common/widgets/CustomPopUp.dart';
import 'package:fursan_travel_app/features/visas/presentation/widget/custom_visa_reservation_form.dart';
import 'package:fursan_travel_app/utils/constants/sizes.dart';

import '../../../common/widgets/appbar/appbar.dart';
import '../../../generated/l10n.dart';
import '../../../routing/routes_name.dart';
import 'controllers/make_reservation/make_visa_reservation_cubit.dart';
import 'widget/make_visa_reservation_Button.dart';

class MakeReservationScreen extends StatelessWidget {
  final String visaId;

  const MakeReservationScreen({super.key, required this.visaId});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: DAppBar(
        title: S.current.visaForm,
        fontSize: AppSizes.fontSizeMd,
        showBackArrow: true,
      ),
      body: BlocProvider(
        create: (context) => serviceLocator<MakeVisaReservationCubit>(),
        child: BlocConsumer<MakeVisaReservationCubit, MakeVisaReservationState>(
          listener: (context, state) {
            // Handle success state
            // if (state is MakeVisaReservationSuccess) {
            //   ScaffoldMessenger.of(context).showSnackBar(
            //     SnackBar(
            //       content: Text(S.current.reservationSuccess),
            //       backgroundColor: Colors.green,
            //     ),
            //   );
            //   // Optionally navigate back or to another screen
            //   // Navigator.pop(context);
            // }

            // Handle failure state
            // if (state is MakeVisaReservationFailure) {
            //   ScaffoldMessenger.of(context).showSnackBar(
            //     SnackBar(
            //       content: Text(S.current.reservationFailed),
            //       backgroundColor: Colors.red,
            //     ),
            //   );
            // }
          },
          builder: (context, state) {
            // Show loading overlay when reservation is in progress
            if (state is MakeVisaReservationLoading) {
              return Stack(
                children: [
                  _buildFormContent(context, _formKey),
                  ModalBarrier(
                    color: Colors.black.withOpacity(0.3),
                    dismissible: false,
                  ),
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(AppSizes.padding),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(AppSizes.borderRadiusLg),
                      ),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                ],
              );
            }

            return _buildFormContent(context, _formKey);
          },
        ),
      ),
    );
  }

  Widget _buildFormContent(BuildContext context, GlobalKey<FormState> formKey) {
    return Form(
      key: formKey,
      child: Padding(
        padding: EdgeInsets.all(AppSizes.padding),
        child: Stack(
          children: [
            const CustomVisaReservationForm(),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: VisaReservationButton(
                onTap: () async {
                  print(visaId);
                  if (formKey.currentState!.validate()) {
                    final message = await context
                        .read<MakeVisaReservationCubit>()
                        .makeVisaReservation(visaID: visaId);

                    print("**********************");
                    print(message);

                    if (message == "success") {
                      CustomMessagePopup.show(
                          context: context,
                          title: S.current.reservation,
                          message: "تم الحجز بنجاح");
                    }
                    Future.delayed(const Duration(seconds: 3), () {
                      Navigator.popAndPushNamed(context, DRoutesName.navigationMenuRoute);
                    });
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
