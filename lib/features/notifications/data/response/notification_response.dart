import 'package:json_annotation/json_annotation.dart';
part 'notification_response.g.dart';

@JsonSerializable()
class NotificationListResponse {
  List<NotificationResponse> NotificationResponseList;
  NotificationListResponse(this.NotificationResponseList);
  factory NotificationListResponse.fromJson(Map<String, dynamic> json) =>_$NotificationListResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$NotificationListResponseToJson(this);
}

@JsonSerializable()
class NotificationResponse {
    @JsonKey(name: 'id')
  num? id;
    @JsonKey(name: 'title_en')
  String? titleEn;
    @JsonKey(name: 'title_ar')
  String? titleAr;
    @JsonKey(name: 'name_en')
  dynamic nameEn;
    @JsonKey(name: 'name_ar')
  dynamic nameAr;
    @JsonKey(name: 'message_en')
  String? messageEn;
    @JsonKey(name: 'message_ar')
  String? messageAr;
    @JsonKey(name: 'type')
  String? type;
    @JsonKey(name: 'seen')
  String? seen;
    @JsonKey(name: 'created_at')
  String? createdAt;
    @JsonKey(name: 'updated_at')
  String? updatedAt;

  NotificationResponse(
      this.id,
      this.titleEn,
      this.titleAr,
      this.nameEn,
      this.nameAr,
      this.messageEn,
      this.messageAr,
      this.type,
      this.seen,
      this.createdAt,
      this.updatedAt);
  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>_$NotificationResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$NotificationResponseToJson(this);
}
