import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fursan_travel_app/app/service_locator/00_service_locator.dart';
import 'package:fursan_travel_app/common/custom_ui.dart';
import 'package:fursan_travel_app/common/widgets/appbar/appbar.dart';
import 'package:fursan_travel_app/features/visas/presentation/widget/custom_booking_button.dart';
import 'package:fursan_travel_app/features/visas/presentation/widget/custom_visa_card_widget.dart';
import 'package:fursan_travel_app/data/network/api_constants.dart';
import 'package:fursan_travel_app/utils/constants/sizes.dart';
import '../../../generated/l10n.dart';
import '../../../routing/routes_name.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/device/device_utility.dart';
import '../../authentication/presentation/controller/log/login_cubit.dart';
import 'controllers/visa_details/visa_details_cubit.dart';
import 'widget/custom_visa_details.dart';

class VisaDetailsScreen extends StatelessWidget {
  final String slugId;

  const VisaDetailsScreen({super.key, required this.slugId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DAppBar(
        title: S.current.visaDetails,
        fontSize: AppSizes.fontSizeMd,
        showBackArrow: true,
      ),
      body: BlocProvider(
        create: (context) => serviceLocator<VisaDetailsCubit>(),
        child: Builder(builder: (context) {
          context.read<VisaDetailsCubit>().getVisaDetails(slugId: slugId);
          return BlocBuilder<VisaDetailsCubit, VisaDetailsState>(
            builder: (context, state) {
              if (state is VisaDetailsSuccess) {
                return Padding(
                  padding: EdgeInsets.all(AppSizes.padding),
                  child: Stack(
                    children: [
                      Container(
                        height: DDeviceUtils.getScreenHeight(context),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              /// flag and price
                              CustomVisaCardWidget(
                                  price: "${state?.visaDetailsModel!.price}",
                                  imagePath:state.visaDetailsModel.imageName!
                                      // "${URL.image}${state.visaDetailsModel.featuredImage?.imageFilename}"
                              ),

                              /// information
                              CustomVisaDetails(
                                icon: Icons.short_text_rounded,
                                title: S.current.information,
                                type: ((S.current.localeee == "ar")
                                        ? state.visaDetailsModel.typeAr
                                        : state.visaDetailsModel.typeEn) ??
                                    S.current.noData,
                                stayDuration:  ((S.current.localeee == "ar")
                                    ? state.visaDetailsModel.stayDurationAr
                                    : state.visaDetailsModel.stayDurationEn) ??
                                    S.current.noData,
                                validDuration:  ((S.current.localeee == "ar")
                                    ? state.visaDetailsModel.validDurationAr
                                    : state.visaDetailsModel.validDurationEn) ??
                                    S.current.noData,
                                workDuration:  ((S.current.localeee == "ar")
                                    ? state.visaDetailsModel.workDurationAr
                                    : state.visaDetailsModel.workDurationEn) ??
                                    S.current.noData,
                              ),

                              /// size
                              SizedBox(
                                height: AppSizes.spaceBtwItems,
                              ),

                              /// requirements
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      blurRadius: AppSizes.borderRadiusMd,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                padding: EdgeInsets.all(AppSizes.padding),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Center(
                                            child: Text(
                                              S.current.requirements,
                                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: ColorRes.primary,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: AppSizes.spaceBtwTexts),
                                          Text(

                                            ((S.current.localeee == "ar")
                                                ? state.visaDetailsModel.rquirementsAr
                                                : state.visaDetailsModel.rquirementsEn) ??
                                                S.current.noData,
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              fontSize: AppSizes.md,
                                            ),
                                            maxLines: 30,

                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(
                                height: AppSizes.spaceBtwItems,
                              ),
                              /// Notes
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      blurRadius: AppSizes.borderRadiusMd,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                padding: EdgeInsets.all(AppSizes.padding),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Center(
                                            child: Text(
                                              S.current.notes,
                                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: ColorRes.primary,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: AppSizes.spaceBtwTexts),
                                          Text(

                                            ((S.current.localeee == "ar")
                                                ? state.visaDetailsModel.notesAr
                                                : state.visaDetailsModel.notesEn) ??
                                                S.current.noData,
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              fontSize: AppSizes.md,
                                            ),
                                            maxLines: 30,

                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              /// size
                              SizedBox(
                                height: AppSizes.spaceBtwItems * 3,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: CustomBookingButton(onTab: () {
                            print("///////////////////**********");
                            print("${state?.visaDetailsModel?.id}");
                            Navigator.pushNamed(context,
                                    DRoutesName.makeVisaReservationRoute,
                                    arguments:
                                        "${state?.visaDetailsModel?.id}");
                            ;
                          })),
                    ],
                  ),
                );
              } else if (state is VisaDetailsLoading) {
                return CustomUI.simpleLoader();
              } else {
                return CustomUI.simpleFailure();
              }
            },
          );
        }),
      ),
    );
  }
}
