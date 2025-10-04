// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visa_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VisaDetailsResponse _$VisaDetailsResponseFromJson(Map<String, dynamic> json) =>
    VisaDetailsResponse(
      json['visa_id'] as String?,
      json['slug'] as String?,
      json['title_en'] as String?,
      json['title_ar'] as String?,
      json['type_en'] as String?,
      json['type_ar'] as String?,
      json['work_duration_days_en'] as String?,
      json['work_duration_days_ar'] as String?,
      json['stay_duration_days_en'] as String?,
      json['stay_duration_days_ar'] as String?,
      json['visa_validity_days_en'] as String?,
      json['visa_validity_days_ar'] as String?,
      json['price'] as String?,
      json['rquirements_ar'] as String?,
      json['rquirements_en'] as String?,
      json['notes_ar'] as String?,
      json['notes_en'] as String?,
      json['image'] as String?,
      json['status_ar'] as String?,
      json['status_en'] as String?,
    );

Map<String, dynamic> _$VisaDetailsResponseToJson(
        VisaDetailsResponse instance) =>
    <String, dynamic>{
      'visa_id': instance.id,
      'slug': instance.slug,
      'title_en': instance.titleEn,
      'title_ar': instance.titleAr,
      'type_en': instance.typeEn,
      'type_ar': instance.typeAr,
      'work_duration_days_en': instance.workDurationEn,
      'work_duration_days_ar': instance.workDurationAr,
      'stay_duration_days_en': instance.stayDurationEn,
      'stay_duration_days_ar': instance.stayDurationAr,
      'visa_validity_days_en': instance.validDurationEn,
      'visa_validity_days_ar': instance.validDurationAr,
      'price': instance.price,
      'rquirements_ar': instance.rquirementsAr,
      'rquirements_en': instance.rquirementsEn,
      'notes_ar': instance.notesAr,
      'notes_en': instance.notesEn,
      'image': instance.imageName,
      'status_en': instance.status_en,
      'status_ar': instance.status_ar,
    };

MakeVisaReservationResponse _$MakeVisaReservationResponseFromJson(
        Map<String, dynamic> json) =>
    MakeVisaReservationResponse();

Map<String, dynamic> _$MakeVisaReservationResponseToJson(
        MakeVisaReservationResponse instance) =>
    <String, dynamic>{};
