import 'package:fursan_travel_app/features/home/data/response/gallery_response.dart';
import 'package:fursan_travel_app/features/home/domain/models/gallary_model.dart';
import 'package:fursan_travel_app/app/extensions.dart';

extension GalleryResponseMapper on GalleryResponse {
  GalleryModel toDomain() {
    return GalleryModel(
      this.id.orZeroNum(),
      this.albumId.orZeroNum(),
      this.originalFilename.orEmpty(),
      this.imageFilename.orEmpty(),
      this.thumbFilename.orEmpty(),
      this.captionEn.orEmpty(),
      this.captionAr.orEmpty(),
      this.createdAt.orEmpty(),
      this.updatedAt.orEmpty(),
      this.imageName.orEmpty(),
    );
  }
}