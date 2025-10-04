// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hotel_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllHotelResponse _$AllHotelResponseFromJson(Map<String, dynamic> json) =>
    AllHotelResponse(
      (json['listHotelResponse'] as List<dynamic>?)
          ?.map((e) => HotelResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllHotelResponseToJson(AllHotelResponse instance) =>
    <String, dynamic>{
      'listHotelResponse': instance.listHotelResponse,
    };

HotelResponse _$HotelResponseFromJson(Map<String, dynamic> json) =>
    HotelResponse(
      hotelId: (json['id'] as num?)?.toInt(),
      hotelName: json['name'] as String?,
      adultSingle: (json['price_single'] as num?)?.toInt(),
      adultDouble: (json['price_double'] as num?)?.toInt(),
      adultTriple: (json['price_triple'] as num?)?.toInt(),
      hotelStar: (json['stars'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HotelResponseToJson(HotelResponse instance) =>
    <String, dynamic>{
      'id': instance.hotelId,
      'stars': instance.hotelStar,
      'name': instance.hotelName,
      'price_single': instance.adultSingle,
      'price_double': instance.adultDouble,
      'price_triple': instance.adultTriple,
    };
