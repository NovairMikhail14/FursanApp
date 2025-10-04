import 'package:json_annotation/json_annotation.dart';
part 'Images-response.g.dart';

@JsonSerializable()
class ImagesTourResponse {
    @JsonKey(name: 'id')
  num? id;
    @JsonKey(name: 'album_id')
  dynamic albumId;
    @JsonKey(name: 'original_filename')
  String? originalFilename;
    @JsonKey(name: 'image_filename')
  String? imageFilename;
    @JsonKey(name: 'thumb_filename')
  String? thumbFilename;
    @JsonKey(name: 'caption_en')
  String? captionEn;
    @JsonKey(name: 'caption_ar')
  String? captionAr;
    @JsonKey(name: 'created_at')
  String? createdAt;
    @JsonKey(name: 'updated_at')
  String? updatedAt;
    @JsonKey(name: 'pivot')
    PivotImageTourResponse? pivot;

    ImagesTourResponse(
      this.id,
      this.albumId,
      this.originalFilename,
      this.imageFilename,
      this.thumbFilename,
      this.captionEn,
      this.captionAr,
      this.createdAt,
      this.updatedAt,
      this.pivot);
    factory ImagesTourResponse.fromJson(Map<String, dynamic> json) =>_$ImagesTourResponseFromJson(json);
    Map<String, dynamic> toJson()=> _$ImagesTourResponseToJson(this);
}
@JsonSerializable()
class PivotImageTourResponse {
    @JsonKey(name: 'product_id')
  num? productId;
    @JsonKey(name: 'image_id')
  num? imageId;
    @JsonKey(name: 'created_at')
  String? createdAt;
    @JsonKey(name: 'updated_at')
  String? updatedAt;

    PivotImageTourResponse(this.productId, this.imageId, this.createdAt, this.updatedAt);
    factory PivotImageTourResponse.fromJson(Map<String, dynamic> json) =>_$PivotImageTourResponseFromJson(json);
    Map<String, dynamic> toJson()=> _$PivotImageTourResponseToJson(this);
}