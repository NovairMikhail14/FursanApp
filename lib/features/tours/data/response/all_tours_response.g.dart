// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_tours_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllToursResponse _$AllToursResponseFromJson(Map<String, dynamic> json) =>
    AllToursResponse(
      (json['tours'] as List<dynamic>)
          .map((e) => TourResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllToursResponseToJson(AllToursResponse instance) =>
    <String, dynamic>{
      'tours': instance.tours,
    };

TourResponse _$TourResponseFromJson(Map<String, dynamic> json) => TourResponse(
      (json['id'] as num?)?.toInt(),
      json['slug'] as String?,
      json['name_en'] as String?,
      json['name_ar'] as String?,
      json['description_en'] as String?,
      json['description_ar'] as String?,
      json['status'] as String?,
      (json['image_id'] as num?)?.toInt(),
      json['created_at'] as String?,
      json['updated_at'] as String?,
      json['image'] as String?,
    );

Map<String, dynamic> _$TourResponseToJson(TourResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'description_en': instance.descriptionEn,
      'description_ar': instance.descriptionAr,
      'status': instance.status,
      'image_id': instance.imageId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'image': instance.images,
    };
