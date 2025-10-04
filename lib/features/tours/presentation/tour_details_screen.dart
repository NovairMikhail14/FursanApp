import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fursan_travel_app/app/service_locator/00_service_locator.dart';
import 'package:fursan_travel_app/features/tours/presentation/widgets/custom_card_tour_widget.dart';
import 'package:fursan_travel_app/features/tours/presentation/widgets/custom_price_card.dart';
import 'package:fursan_travel_app/features/tours/presentation/widgets/custom_tour_details.dart';
import '../../../common/custom_ui.dart';
import '../../../common/widgets/appbar/appbar.dart';
import '../../../generated/l10n.dart';
import '../../../routing/routes_name.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/device/device_utility.dart';
import '../../visas/presentation/widget/custom_booking_button.dart';
import 'controllers/tour_details/tour_details_cubit.dart';

class TourDetailsScreen extends StatelessWidget {
  final String slugID;

  const TourDetailsScreen({super.key, required this.slugID});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DAppBar(
        title: S.current.tourDetails,
        fontSize: AppSizes.fontSizeMd,
        showBackArrow: true,
      ),
      body: BlocProvider(
        create: (context) => serviceLocator<TourDetailsCubit>(),
        child: Builder(builder: (context) {
          context.read<TourDetailsCubit>().getTourDetails(slugID: slugID);
          return BlocBuilder<TourDetailsCubit, TourDetailsState>(
            builder: (context, state) {
              if (state is TourDetailsSuccess) {
                print(state.tourDetailsModel.image);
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
                              CustomCardTourWidget(
                                  imagePath:
                                      "${state.tourDetailsModel.image}"),

                              /// informations
                              CustomTourDetails(
                                icon: Icons.short_text_rounded,
                                title: S.current.program,
                                body: ((S.current.localeee == "ar")
                                    ? state.tourDetailsModel.programAr
                                    : state.tourDetailsModel.programEn) ?? S.current.noData,

                              ),

                              /// size
                              SizedBox(
                                height: AppSizes.spaceBtwItems,
                              ),

                              /// Included
                              CustomTourDetails(
                                icon: Icons.playlist_add_check_rounded,
                                title: S.current.included,
                                body: ((S.current.localeee == "ar")
                                        ? state.tourDetailsModel.includeAr
                                        : state.tourDetailsModel.includeEn) ??
                                    S.current.noData,
                              ),

                              /// Size
                              SizedBox(
                                height: AppSizes.spaceBtwItems,
                              ),

                              /// Excluded
                              CustomTourDetails(
                                icon: Icons.playlist_add_check_rounded,
                                title: S.current.exclude,
                                body: ((S.current.localeee == "ar")
                                        ? state.tourDetailsModel.excludeAr
                                        : state.tourDetailsModel.excludeEn) ??
                                    S.current.noData,
                              ),

                              /// Size
                              SizedBox(
                                height: AppSizes.spaceBtwItems,
                              ),
                              CustomPriceCard(
                                hotels: state.tourDetailsModel.hotels
                              ),
                              // hotels: state.tourDetailsModel.hotels,),

                              /// Size
                              SizedBox(
                                height: AppSizes.spaceEndScreen,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: CustomBookingButton(
                            onTab: () {
                              Navigator.pushNamed(
                                context,
                                DRoutesName.makeTourReservationRoute,
                                arguments: {
                                  'tourId': state.tourDetailsModel.id,
                                  'hotels': state.tourDetailsModel.hotels,
                                },
                              );
                            },
                          ),
                      ),
                    ],
                  ),
                );
              } else if (state is TourDetailsLoading) {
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
