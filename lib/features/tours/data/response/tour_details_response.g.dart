// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tour_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TourDetailsResponse _$TourDetailsResponseFromJson(Map<String, dynamic> json) =>
    TourDetailsResponse(
      id: (json['id'] as num).toInt(),
      slug: json['slug'] as String,
      nameEn: json['nameEn'] as String?,
      nameAr: json['nameAr'] as String?,
      durationEn: json['durationEn'] as String?,
      durationAr: json['durationAr'] as String?,
      programEn: json['programEn'] as String?,
      programAr: json['programAr'] as String?,
      includeAr: json['includeAr'] as String?,
      excludeAr: json['excludeAr'] as String?,
      includeEn: json['includeEn'] as String?,
      excludeEn: json['excludeEn'] as String?,
      image: json['image'] as String?,
      hotels: (json['hotels'] as List<dynamic>?)
          ?.map((e) => HotelResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TourDetailsResponseToJson(
        TourDetailsResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'nameEn': instance.nameEn,
      'nameAr': instance.nameAr,
      'durationEn': instance.durationEn,
      'durationAr': instance.durationAr,
      'programEn': instance.programEn,
      'programAr': instance.programAr,
      'includeAr': instance.includeAr,
      'excludeAr': instance.excludeAr,
      'includeEn': instance.includeEn,
      'excludeEn': instance.excludeEn,
      'image': instance.image,
      'hotels': instance.hotels,
    };

ReservationTourResponse _$ReservationTourResponseFromJson(
        Map<String, dynamic> json) =>
    ReservationTourResponse(
      json['status'] as String,
    );

Map<String, dynamic> _$ReservationTourResponseToJson(
        ReservationTourResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
    };
