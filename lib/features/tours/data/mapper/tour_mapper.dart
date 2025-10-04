import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/hotels/Data/mapper/hotel_mapper.dart';
import 'package:fursan_travel_app/features/search/data/response/Images-response.dart';
import 'package:fursan_travel_app/features/tours/data/response/all_tours_response.dart';
import 'package:fursan_travel_app/features/tours/data/response/tour_details_response.dart';
import 'package:fursan_travel_app/features/tours/domain/model/all_tours_model.dart';
import 'package:fursan_travel_app/features/tours/domain/model/reservation_tour_model.dart';
import 'package:fursan_travel_app/features/tours/domain/model/tour_details_model.dart';

extension TourResponseMapper on TourResponse {
  TourModel toDomain() {
    return TourModel(
      this.id.orZero(),
      this.slug.orEmpty(),
      this.nameEn.orEmpty(),
      this.nameAr.orEmpty(),
      this.descriptionEn.orEmpty(),
      this.descriptionAr.orEmpty(),
      this.status.orEmpty(),
      this.imageId.orZero(),
      this.createdAt.orEmpty(),
      this.updatedAt.orEmpty(),
      this.images.orEmpty(),
    );
  }
}

extension PivotTourResponseMapper on PivotImageTourResponse {
  PivotTourModel toDomain() {
    return PivotTourModel(
      productId.orZeroNum(),
      imageId.orZeroNum(),
      createdAt.orEmpty(),
      updatedAt.orEmpty(),
    );
  }
}

extension AllToursResponseMapper on AllToursResponse {
  AllToursModel toDomain() {
    return AllToursModel(
      tours.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension TourDetailsResponseMapper on TourDetailsResponse {
  TourDetailsModel toDomain() {
    return TourDetailsModel(
    this.id.orZero(),
    this.slug.orEmpty(),
    this.nameEn.orEmpty(),
    this.nameAr.orEmpty(),
    this.durationEn.orEmpty(),
    this.durationAr.orEmpty(),
    this.programEn.orEmpty(),
    this.programAr.orEmpty(),
    this.includeAr.orEmpty(),
    this.excludeAr.orEmpty(),
    this.includeEn.orEmpty(),
    this.excludeEn.orEmpty(),
    this.image.orEmpty(),
    this.hotels?.map((h) => h.toDomain()).toList() ?? [],
    );
  }
}

extension ReservationTourResponseMapper on ReservationTourResponse{
  ReservationTourModel  toDomain(){
    return ReservationTourModel(this.status);
  }
} 