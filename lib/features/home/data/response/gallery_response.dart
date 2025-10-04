import 'package:json_annotation/json_annotation.dart';
part 'gallery_response.g.dart';

@JsonSerializable()
class GalleryResponse {
  @JsonKey(name: 'id')
  final num? id;
  @JsonKey(name: 'album_id')
  num? albumId;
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
  @JsonKey(name: 'image_name')
  String? imageName;

  GalleryResponse(
      this.id,
      this.albumId,
      this.originalFilename,
      this.imageFilename,
      this.thumbFilename,
      this.captionEn,
      this.captionAr,
      this.createdAt,
      this.updatedAt,
      this.imageName);
  factory GalleryResponse.fromJson(Map<String, dynamic> json) =>_$GalleryResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$GalleryResponseToJson(this);
}
