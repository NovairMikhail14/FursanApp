import 'Images-response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'Searched_item_list_response.g.dart';
@JsonSerializable()
class AllSearchItemsResponse {
  List<SearchedItemListResponse>? items;
  AllSearchItemsResponse({this.items});
  factory AllSearchItemsResponse.fromJson(Map<String, dynamic> json) =>_$AllSearchItemsResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$AllSearchItemsResponseToJson(this);
}

@JsonSerializable()
class SearchedItemListResponse {
  @JsonKey(name: 'id')
  num? id;
  @JsonKey(name: 'category_id')
  num? categoryId;
  @JsonKey(name: 'slug')
  String? slug;
  @JsonKey(name: 'name_en')
  String? nameEn;
  @JsonKey(name: 'name_ar')
  String? nameAr;
  @JsonKey(name: 'offer_title_en')
  dynamic offerTitleEn;
  @JsonKey(name: 'offer_title_ar')
  dynamic offerTitleAr;
  @JsonKey(name: 'duration_en')
  String? durationEn;
  @JsonKey(name: 'duration_ar')
  String? durationAr;
  @JsonKey(name: 'info_ar')
  String? infoAr;
  @JsonKey(name: 'program_ar')
  String? programAr;
  @JsonKey(name: 'include_ar')
  String? includeAr;
  @JsonKey(name: 'exclude_ar')
  String? excludeAr;
  @JsonKey(name: 'notes_ar')
  String? notesAr;
  @JsonKey(name: 'status')
  String? status;
  @JsonKey(name: 'order')
  num? order;
  @JsonKey(name: 'info_en')
  String? infoEn;
  @JsonKey(name: 'program_en')
  String? programEn;
  @JsonKey(name: 'include_en')
  String? includeEn;
  @JsonKey(name: 'exclude_en')
  String? excludeEn;
  @JsonKey(name: 'notes_en')
  String? notesEn;
  @JsonKey(name: 'tkt_single_price')
  num? tktSinglePrice;
  @JsonKey(name: 'tkt_trible_price')
  num? tktTriblePrice;
  @JsonKey(name: 'tkt_chd2_price')
  num? tktChd2Price;
  @JsonKey(name: 'tkt_chd6_price')
  num? tktChd6Price;
  @JsonKey(name: 'tkt_enf_price')
  num? tktEnfPrice;
  @JsonKey(name: 'trans_single_price')
  num? transSinglePrice;
  @JsonKey(name: 'trans_trible_price')
  num? transTriblePrice;
  @JsonKey(name: 'trans_chd2_price')
  num? transChd2Price;
  @JsonKey(name: 'trans_chd6_price')
  num? transChd6Price;
  @JsonKey(name: 'trans_enf_price')
  num? transEnfPrice;
  @JsonKey(name: 'hotel_single_price')
  num? hotelSinglePrice;
  @JsonKey(name: 'hotel_trible_price')
  num? hotelTriblePrice;
  @JsonKey(name: 'hotel_chd2_price')
  num? hotelChd2Price;
  @JsonKey(name: 'hotel_chd6_price')
  num? hotelChd6Price;
  @JsonKey(name: 'hotel_enf_price')
  num? hotelEnfPrice;
  @JsonKey(name: 'visa_single_price')
  num? visaSinglePrice;
  @JsonKey(name: 'visa_trible_price')
  num? visaTriblePrice;
  @JsonKey(name: 'visa_chd2_price')
  num? visaChd2Price;
  @JsonKey(name: 'visa_chd6_price')
  num? visaChd6Price;
  @JsonKey(name: 'visa_enf_price')
  num? visaEnfPrice;
  @JsonKey(name: 'seats_available')
  num? seatsAvailable;
  @JsonKey(name: 'file')
  String? file;
  @JsonKey(name: 'commition')
  String? commition;
  @JsonKey(name: 'start_date')
  String? startDate;
  @JsonKey(name: 'end_date')
  String? endDate;
  @JsonKey(name: 'created_at')
  String? createdAt;
  @JsonKey(name: 'updated_at')
  String? updatedAt;
  @JsonKey(name: 'category')
  dynamic category;

  List<ImagesTourResponse>? images;

  SearchedItemListResponse(this.id,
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
  factory SearchedItemListResponse.fromJson(Map<String, dynamic> json) =>_$SearchedItemListResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$SearchedItemListResponseToJson(this);
}
