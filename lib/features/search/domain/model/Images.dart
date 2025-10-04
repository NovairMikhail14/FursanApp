import 'package:json_annotation/json_annotation.dart';

class ImagesModel {
  num id;
  dynamic albumId;
  String originalFilename;
  String imageFilename;
  String thumbFilename;
  String captionEn;
  String captionAr;
  String createdAt;
  String updatedAt;
  PivotImageModel pivot;

  ImagesModel(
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
}
class PivotImageModel {
  num productId;
  num imageId;
  String createdAt;
  String updatedAt;

  PivotImageModel(this.productId, this.imageId, this.createdAt, this.updatedAt);
}