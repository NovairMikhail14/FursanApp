// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_visas_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllVisasResponse _$AllVisasResponseFromJson(Map<String, dynamic> json) =>
    AllVisasResponse(
      visas: (json['visas'] as List<dynamic>?)
          ?.map((e) => VisaResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllVisasResponseToJson(AllVisasResponse instance) =>
    <String, dynamic>{
      'visas': instance.visas,
    };

VisaResponse _$VisaResponseFromJson(Map<String, dynamic> json) => VisaResponse(
      json['id'] as num?,
      json['slug'] as String?,
      json['title_en'] as String?,
      json['title_ar'] as String?,
      json['image'] as String?,
    );

Map<String, dynamic> _$VisaResponseToJson(VisaResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title_en': instance.titleEn,
      'title_ar': instance.titleAr,
      'image': instance.imageName,
    };
