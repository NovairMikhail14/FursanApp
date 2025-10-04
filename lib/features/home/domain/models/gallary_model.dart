class GalleryModel {
  num id;
  num albumId;
  String originalFilename;
  String imageFilename;
  String thumbFilename;
  String captionEn;
  String captionAr;
  String createdAt;
  String updatedAt;
  String imageName;

  GalleryModel(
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
}
