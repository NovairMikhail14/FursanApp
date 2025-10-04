import 'package:json_annotation/json_annotation.dart';
part 'hotel_response.g.dart';

@JsonSerializable()
class AllHotelResponse{
List<HotelResponse>? listHotelResponse;
AllHotelResponse(this.listHotelResponse);
  factory AllHotelResponse.fromJson(Map<String, dynamic> json) =>_$AllHotelResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$AllHotelResponseToJson(this);
}


@JsonSerializable()
class HotelResponse {
  @JsonKey(name: 'id')
  final int? hotelId;

  @JsonKey(name: 'stars')
  final int? hotelStar;

  @JsonKey(name: 'name')
  final String? hotelName;

  @JsonKey(name: 'price_single')
  final int? adultSingle;

  @JsonKey(name: 'price_double')
  final int? adultDouble;

  @JsonKey(name: 'price_triple')
  final int? adultTriple;


  HotelResponse({
    required this.hotelId,
    required this.hotelName,
    required this.adultSingle,
    required this.adultDouble,
    required this.adultTriple,
    required this.hotelStar,
  });
  factory HotelResponse.fromJson(Map<String, dynamic> json) =>_$HotelResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$HotelResponseToJson(this);
}
