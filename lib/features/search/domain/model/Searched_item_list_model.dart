import 'package:fursan_travel_app/features/search/domain/model/Images.dart';

class AllSearchItemsModel {
  List<SearchedItemListModel> items;
  AllSearchItemsModel(this.items);
}

class SearchedItemListModel {
  num id;
  num categoryId;
  String slug;
  String nameEn;
  String nameAr;
  dynamic offerTitleEn;
  dynamic offerTitleAr;
  String durationEn;
  String durationAr;
  String infoAr;
  String programAr;
  String includeAr;
  String excludeAr;
  String notesAr;
  String status;
  num order;
  String infoEn;
  String programEn;
  String includeEn;
  String excludeEn;
  String notesEn;
  num tktSinglePrice;
  num tktTriblePrice;
  num tktChd2Price;
  num tktChd6Price;
  num tktEnfPrice;
  num transSinglePrice;
  num transTriblePrice;
  num transChd2Price;
  num transChd6Price;
  num transEnfPrice;
  num hotelSinglePrice;
  num hotelTriblePrice;
  num hotelChd2Price;
  num hotelChd6Price;
  num hotelEnfPrice;
  num visaSinglePrice;
  num visaTriblePrice;
  num visaChd2Price;
  num visaChd6Price;
  num visaEnfPrice;
  num seatsAvailable;
  String file;
  String commition;
  String startDate;
  String endDate;
  String createdAt;
  String updatedAt;
  dynamic category;
  List<ImagesModel> images;

  SearchedItemListModel(
      this.id,
      this.categoryId,
      this.slug,
      this.nameEn,
      this.nameAr,
      this.offerTitleEn,
      this.offerTitleAr,
      this.durationEn,
      this.durationAr,
      this.infoAr,
      this.programAr,
      this.includeAr,
      this.excludeAr,
      this.notesAr,
      this.status,
      this.order,
      this.infoEn,
      this.programEn,
      this.includeEn,
      this.excludeEn,
      this.notesEn,
      this.tktSinglePrice,
      this.tktTriblePrice,
      this.tktChd2Price,
      this.tktChd6Price,
      this.tktEnfPrice,
      this.transSinglePrice,
      this.transTriblePrice,
      this.transChd2Price,
      this.transChd6Price,
      this.transEnfPrice,
      this.hotelSinglePrice,
      this.hotelTriblePrice,
      this.hotelChd2Price,
      this.hotelChd6Price,
      this.hotelEnfPrice,
      this.visaSinglePrice,
      this.visaTriblePrice,
      this.visaChd2Price,
      this.visaChd6Price,
      this.visaEnfPrice,
      this.seatsAvailable,
      this.file,
      this.commition,
      this.startDate,
      this.endDate,
      this.createdAt,
      this.updatedAt,
      this.category,
      this.images);
}