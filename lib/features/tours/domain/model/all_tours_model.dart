class AllToursModel {
  List<TourModel> tours;
  AllToursModel(this.tours);

}

class TourModel {
  int id;
  String slug;
  String nameEn;
  String nameAr;
  String descriptionEn;
  String descriptionAr;
  String status;
  int imageId;
  String createdAt;
  String updatedAt;
  String images;

  TourModel(
    this.id,
    this.slug,
    this.nameEn,
    this.nameAr,
    this.descriptionEn,
    this.descriptionAr,
    this.status,
    this.imageId,
    this.createdAt,
    this.updatedAt,
    this.images,
  );

}

class PivotTourModel {
  PivotTourModel(
    this.productId,
    this.imageId,
    this.createdAt,
    this.updatedAt,
  );

  num productId;
  num imageId;
  String createdAt;
  String updatedAt;
}
