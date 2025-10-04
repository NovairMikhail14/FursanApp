class AllVisasModel {
  List<VisaModel> visas;
  AllVisasModel(this.visas);
}

class VisaModel {
  VisaModel(
    this.id,
    this.slug,
    this.titleEn,
    this.titleAr,
    this.imageName,
  );
  num id;
  String slug;
  String titleEn;
  String titleAr;String imageName;


}

