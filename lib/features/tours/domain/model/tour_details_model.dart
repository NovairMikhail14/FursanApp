
import 'package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart';

class TourDetailsModel {
  final int id;
  final String slug;
  final String nameEn;
  final String nameAr;
  final String durationEn;
  final String durationAr;
  final String programEn;
  final String programAr;
  final String includeAr;
  final String excludeAr;
  final String includeEn;
  final String excludeEn;
  final String image;
  final List<HotelModel> hotels;

  TourDetailsModel(
    this.id,
    this.slug,
    this.nameEn,
    this.nameAr,
    this.durationEn,
    this.durationAr,
    this.programEn,
    this.programAr,
    this.includeAr,
    this.excludeAr,
    this.includeEn,
    this.excludeEn,
    this.image,
    this.hotels,
  );

}
