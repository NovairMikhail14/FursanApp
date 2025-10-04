// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Images-response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImagesTourResponse _$ImagesTourResponseFromJson(Map<String, dynamic> json) =>
    ImagesTourResponse(
      json['id'] as num?,
      json['album_id'],
      json['original_filename'] as String?,
      json['image_filename'] as String?,
      json['thumb_filename'] as String?,
      json['caption_en'] as String?,
      json['caption_ar'] as String?,
      json['created_at'] as String?,
      json['updated_at'] as String?,
      json['pivot'] == null
          ? null
          : PivotImageTourResponse.fromJson(
              json['pivot'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ImagesTourResponseToJson(ImagesTourResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'album_id': instance.albumId,
      'original_filename': instance.originalFilename,
      'image_filename': instance.imageFilename,
      'thumb_filename': instance.thumbFilename,
      'caption_en': instance.captionEn,
      'caption_ar': instance.captionAr,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'pivot': instance.pivot,
    };

PivotImageTourResponse _$PivotImageTourResponseFromJson(
        Map<String, dynamic> json) =>
    PivotImageTourResponse(
      json['product_id'] as num?,
      json['image_id'] as num?,
      json['created_at'] as String?,
      json['updated_at'] as String?,
    );

Map<String, dynamic> _$PivotImageTourResponseToJson(
        PivotImageTourResponse instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'image_id': instance.imageId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
