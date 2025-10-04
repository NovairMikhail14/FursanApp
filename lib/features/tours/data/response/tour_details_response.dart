
import 'package:fursan_travel_app/features/hotels/Data/response/hotel_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'tour_details_response.g.dart';

@JsonSerializable()
class TourDetailsResponse {
  final int id;
  final String slug;
  final String? nameEn;
  final String? nameAr;
  final String? durationEn;
  final String? durationAr;
  final String? programEn;
  final String? programAr;
  final String? includeAr;
  final String? excludeAr;
  final String? includeEn;
  final String? excludeEn;
  final String? image;
  final List<HotelResponse>? hotels;

  TourDetailsResponse({
    required this.id,
    required this.slug,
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
    required this.hotels,
  });
  factory TourDetailsResponse.fromJson(Map<String, dynamic> json) =>_$TourDetailsResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$TourDetailsResponseToJson(this);
}
@JsonSerializable()
class ReservationTourResponse{
  ReservationTourResponse(
    this.status,
  );

  String status;
    factory ReservationTourResponse.fromJson(Map<String, dynamic> json) =>_$ReservationTourResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$ReservationTourResponseToJson(this);
}
