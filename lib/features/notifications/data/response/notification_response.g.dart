// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationListResponse _$NotificationListResponseFromJson(
        Map<String, dynamic> json) =>
    NotificationListResponse(
      (json['NotificationResponseList'] as List<dynamic>)
          .map((e) => NotificationResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NotificationListResponseToJson(
        NotificationListResponse instance) =>
    <String, dynamic>{
      'NotificationResponseList': instance.NotificationResponseList,
    };

NotificationResponse _$NotificationResponseFromJson(
        Map<String, dynamic> json) =>
    NotificationResponse(
      json['id'] as num?,
      json['title_en'] as String?,
      json['title_ar'] as String?,
      json['name_en'],
      json['name_ar'],
      json['message_en'] as String?,
      json['message_ar'] as String?,
      json['type'] as String?,
      json['seen'] as String?,
      json['created_at'] as String?,
      json['updated_at'] as String?,
    );

Map<String, dynamic> _$NotificationResponseToJson(
        NotificationResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_en': instance.titleEn,
      'title_ar': instance.titleAr,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'message_en': instance.messageEn,
      'message_ar': instance.messageAr,
      'type': instance.type,
      'seen': instance.seen,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
