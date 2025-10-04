// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Searched_item_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllSearchItemsResponse _$AllSearchItemsResponseFromJson(
        Map<String, dynamic> json) =>
    AllSearchItemsResponse(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) =>
              SearchedItemListResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllSearchItemsResponseToJson(
        AllSearchItemsResponse instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

SearchedItemListResponse _$SearchedItemListResponseFromJson(
        Map<String, dynamic> json) =>
    SearchedItemListResponse(
      json['id'] as num?,
      json['category_id'] as num?,
      json['slug'] as String?,
      json['name_en'] as String?,
      json['name_ar'] as String?,
      json['offer_title_en'],
      json['offer_title_ar'],
      json['duration_en'] as String?,
      json['duration_ar'] as String?,
      json['info_ar'] as String?,
      json['program_ar'] as String?,
      json['include_ar'] as String?,
      json['exclude_ar'] as String?,
      json['notes_ar'] as String?,
      json['status'] as String?,
      json['order'] as num?,
      json['info_en'] as String?,
      json['program_en'] as String?,
      json['include_en'] as String?,
      json['exclude_en'] as String?,
      json['notes_en'] as String?,
      json['tkt_single_price'] as num?,
      json['tkt_trible_price'] as num?,
      json['tkt_chd2_price'] as num?,
      json['tkt_chd6_price'] as num?,
      json['tkt_enf_price'] as num?,
      json['trans_single_price'] as num?,
      json['trans_trible_price'] as num?,
      json['trans_chd2_price'] as num?,
      json['trans_chd6_price'] as num?,
      json['trans_enf_price'] as num?,
      json['hotel_single_price'] as num?,
      json['hotel_trible_price'] as num?,
      json['hotel_chd2_price'] as num?,
      json['hotel_chd6_price'] as num?,
      json['hotel_enf_price'] as num?,
      json['visa_single_price'] as num?,
      json['visa_trible_price'] as num?,
      json['visa_chd2_price'] as num?,
      json['visa_chd6_price'] as num?,
      json['visa_enf_price'] as num?,
      json['seats_available'] as num?,
      json['file'] as String?,
      json['commition'] as String?,
      json['start_date'] as String?,
      json['end_date'] as String?,
      json['created_at'] as String?,
      json['updated_at'] as String?,
      json['category'],
      (json['images'] as List<dynamic>?)
          ?.map((e) => ImagesTourResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchedItemListResponseToJson(
        SearchedItemListResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'slug': instance.slug,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'offer_title_en': instance.offerTitleEn,
      'offer_title_ar': instance.offerTitleAr,
      'duration_en': instance.durationEn,
      'duration_ar': instance.durationAr,
      'info_ar': instance.infoAr,
      'program_ar': instance.programAr,
      'include_ar': instance.includeAr,
      'exclude_ar': instance.excludeAr,
      'notes_ar': instance.notesAr,
      'status': instance.status,
      'order': instance.order,
      'info_en': instance.infoEn,
      'program_en': instance.programEn,
      'include_en': instance.includeEn,
      'exclude_en': instance.excludeEn,
      'notes_en': instance.notesEn,
      'tkt_single_price': instance.tktSinglePrice,
      'tkt_trible_price': instance.tktTriblePrice,
      'tkt_chd2_price': instance.tktChd2Price,
      'tkt_chd6_price': instance.tktChd6Price,
      'tkt_enf_price': instance.tktEnfPrice,
      'trans_single_price': instance.transSinglePrice,
      'trans_trible_price': instance.transTriblePrice,
      'trans_chd2_price': instance.transChd2Price,
      'trans_chd6_price': instance.transChd6Price,
      'trans_enf_price': instance.transEnfPrice,
      'hotel_single_price': instance.hotelSinglePrice,
      'hotel_trible_price': instance.hotelTriblePrice,
      'hotel_chd2_price': instance.hotelChd2Price,
      'hotel_chd6_price': instance.hotelChd6Price,
      'hotel_enf_price': instance.hotelEnfPrice,
      'visa_single_price': instance.visaSinglePrice,
      'visa_trible_price': instance.visaTriblePrice,
      'visa_chd2_price': instance.visaChd2Price,
      'visa_chd6_price': instance.visaChd6Price,
      'visa_enf_price': instance.visaEnfPrice,
      'seats_available': instance.seatsAvailable,
      'file': instance.file,
      'commition': instance.commition,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'category': instance.category,
      'images': instance.images,
    };
