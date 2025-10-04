import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart';

import '../../../../generated/l10n.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

class CustomPriceCard extends StatelessWidget {
  final List<HotelModel>? hotels;

  const CustomPriceCard({
    super.key,
    required this.hotels,
  });

  @override
  Widget build(BuildContext context) {
    if (hotels == null || hotels!.isEmpty) {
      return Text(S.current.noHotelsAvailable);
    }

    return Container(
      margin: EdgeInsets.only(bottom: AppSizes.md),
      padding: EdgeInsets.all(AppSizes.padding),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Main Hotels Title
          Padding(
            padding: EdgeInsets.only(bottom: AppSizes.spaceBtwSections),
            child: Row(
              children: [
                Text(
                  S.current.hotels,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: AppSizes.fontSizeMd,
                    color: ColorRes.primary,
                  ),
                ),

              ],
            ),
          ),

          /// Hotel Items (each as collapsible)
          ...hotels!.map((hotel) {
            return ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      hotel.hotelName,
                      style: TextStyle(
                        fontSize: AppSizes.fontSizeSm,
                        fontWeight: FontWeight.w600,
                        color: ColorRes.grey2,
                      ),
                    ),
                  ),
                  Row(
                    children: List.generate(
                      hotel.hotelStar,
                          (index) => Icon(
                        Icons.star,
                        size: 16,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                ],
              ),
              childrenPadding: EdgeInsets.symmetric(vertical: AppSizes.sm),
              children: [
                _roomPriceRow(hotel.adultSingle, hotel.adultDouble, hotel.adultTriple),
                SizedBox(height: AppSizes.spaceBtwItems),

                _sectionTitle(S.current.childPolicy),
                SizedBox(height: AppSizes.xs),
                Text(
                  S.current.childrenPolicyDetails,
                  style: TextStyle(
                    fontSize: AppSizes.fontSizeSm,
                    color: ColorRes.grey2,
                  ),
                ),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: AppSizes.fontSizeSm,
        fontWeight: FontWeight.w600,
        color: ColorRes.grey2,
      ),
    );
  }

  Widget _roomPriceRow(int single, int double, int triple) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _priceCard(label: S.current.singleRoom, price: single.toString())),
        SizedBox(width: AppSizes.sm),
        Expanded(child: _priceCard(label: S.current.doubleRoom, price: double.toString())),
        SizedBox(width: AppSizes.sm),
        Expanded(child: _priceCard(label: S.current.tripleRoom, price: triple.toString())),
      ],
    );
  }

  Widget _priceCard({required String label, required String price}) {
    return Container(
      padding: EdgeInsets.all(AppSizes.sm),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusSm),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppSizes.fontSizeSemiS,
              fontWeight: FontWeight.w500,
              color: ColorRes.grey2,
            ),
          ),
          SizedBox(height: AppSizes.spaceBtwTexts),
          Text(
            price,
            style: TextStyle(
              fontSize: AppSizes.fontSizeSm,
              fontWeight: FontWeight.bold,
              color: ColorRes.grey2,
            ),
          ),
        ],
      ),
    );
  }
}



Widget _buildHotelStars(int starCount) {
  return Row(
    children: List.generate(
      starCount,
          (index) => Icon(
        Icons.star,
        color: Colors.amber,
        size: 16,
      ),
    ),
  );
}

