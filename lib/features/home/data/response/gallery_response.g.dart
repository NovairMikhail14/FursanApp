// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryResponse _$GalleryResponseFromJson(Map<String, dynamic> json) =>
    GalleryResponse(
      json['id'] as num?,
      json['album_id'] as num?,
      json['original_filename'] as String?,
      json['image_filename'] as String?,
      json['thumb_filename'] as String?,
      json['caption_en'] as String?,
      json['caption_ar'] as String?,
      json['created_at'] as String?,
      json['updated_at'] as String?,
      json['image_name'] as String?,
    );

Map<String, dynamic> _$GalleryResponseToJson(GalleryResponse instance) =>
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
      'image_name': instance.imageName,
    };
