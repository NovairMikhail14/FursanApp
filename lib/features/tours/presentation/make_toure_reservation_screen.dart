import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fursan_travel_app/app/service_locator/00_service_locator.dart';
import 'package:fursan_travel_app/common/widgets/CustomPopUp.dart';
import 'package:fursan_travel_app/common/widgets/appbar/appbar.dart';
import 'package:fursan_travel_app/features/tours/presentation/widgets/custom_tour_reservation_form.dart';
import 'package:fursan_travel_app/features/tours/presentation/widgets/tour_reservation_button.dart';
import 'package:fursan_travel_app/utils/constants/sizes.dart';
import '../../../generated/l10n.dart';
import '../../../routing/routes_name.dart';
import 'controllers/make_reservation/make_tour_reservation_cubit.dart';

class MakeToureReservationScreen extends StatelessWidget {
  const MakeToureReservationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final int tourId = args['tourId'];
    // final List<HotelDetails> hotels = List<HotelDetails>.from(args['hotels']);

    return Scaffold(
      appBar: DAppBar(
        title: S.current.tourForm,
        fontSize: AppSizes.fontSizeMd,
        showBackArrow: true,
      ),
      body: BlocProvider(
        create: (context) {
          final cubit = serviceLocator<MakeTourReservationCubit>();
          // cubit.setAvailableHotels(hotels);
          cubit.setTour(tourId);
          return cubit;
        },
        child: BlocBuilder<MakeTourReservationCubit, MakeTourReservationState>(
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.all(AppSizes.padding),
                child: Stack(
                  children: [
                    const CustomTourReservationForm(),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: TourReservationButton(
                        onTap: () async {
                          // if (_formKey.currentState!.validate()) {
                          //   final message = await context
                          //       .read<MakeTourReservationCubit>()
                          //       .makeTourReservation();
                          //
                          //   if (message != null) {
                          //      CustomMessagePopup.show(
                          //       context: context,
                          //       title: S.current.reservation,
                          //       message: message,
                          //     );
                          //      if(message == "تم الحجز بنجاح"){
                          //        Future.delayed(const Duration(seconds: 3), () {
                          //          Navigator.popAndPushNamed(context, DRoutesName.navigationMenuRoute);
                          //        });
                          //      }
                          //
                          //
                          //   }
                          //
                          // }
                        },
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
