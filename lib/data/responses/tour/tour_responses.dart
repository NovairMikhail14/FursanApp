// import 'package:json_annotation/json_annotation.dart';
// part 'tour_responses.g.dart';
//
// @JsonSerializable()
// class ProgramResponse {
//   @JsonKey(name: "id")
//   final int? id;
//   @JsonKey(name: "name_en")
//   final String? name_en;
//   @JsonKey(name: "name_ar")
//   final String? name_ar;
//   @JsonKey(name: "desc_en")
//   final String? desc_en;
//   @JsonKey(name: "desc_ar")
//   final String? desc_ar;
//
//   ProgramResponse(
//       this.id, this.name_en, this.name_ar, this.desc_en, this.desc_ar);
//
//   factory ProgramResponse.fromJson(Map<String, dynamic> json) =>_$ProgramResponseFromJson(json);
//   Map<String, dynamic> toJson()=> _$ProgramResponseToJson(this);
// }
//
// @JsonSerializable()
// class TourResponse {
//   @JsonKey(name: "id")
//   int? id;
//   @JsonKey(name: "slug")
//   String? slug;
//   @JsonKey(name: "name_en")
//   String? name_en;
//   @JsonKey(name: "name_ar")
//   String? name_ar;
//   @JsonKey(name: "slogan_en")
//   String? slogan_en;
//   @JsonKey(name: "slogan_ar")
//   String? slogan_ar;
//   @JsonKey(name: "image")
//   String? image;
//   @JsonKey(name: "offer_title_en")
//   String? offer_title_en;
//   @JsonKey(name: "offer_title_ar")
//   String? offer_title_ar;
//   @JsonKey(name: "duration")
//   String? duration;
//   @JsonKey(name: "info_en")
//   String? info_en;
//   @JsonKey(name: "info_ar")
//   String? info_ar;
//   @JsonKey(name: "include_en")
//   String? include_en;
//   @JsonKey(name: "include_ar")
//   String? include_ar;
//   @JsonKey(name: "exclude_en")
//   String? exclude_en;
//   @JsonKey(name: "exclude_ar")
//   String? exclude_ar;
//   @JsonKey(name: "notes_en")
//   String? notes_en;
//   @JsonKey(name: "notes_ar")
//   String? notes_ar;
//   @JsonKey(name: "single_price")
//   String? single_price;
//   @JsonKey(name: "double_price")
//   String? double_price;
//   @JsonKey(name: "triple_price")
//   String? triple_price;
//   @JsonKey(name: "status")
//   String? status;
//   @JsonKey(name: "order")
//   String? order;
//   @JsonKey(name: "programs")
//   List<ProgramResponse>? programsResponse;
//
//   TourResponse(
//       this.id,
//       this.slug,
//       this.name_en,
//       this.name_ar,
//       this.slogan_en,
//       this.slogan_ar,
//       this.image,
//       this.offer_title_en,
//       this.offer_title_ar,
//       this.duration,
//       this.info_en,
//       this.info_ar,
//       this.include_en,
//       this.include_ar,
//       this.exclude_en,
//       this.exclude_ar,
//       this.notes_en,
//       this.notes_ar,
//       this.single_price,
//       this.double_price,
//       this.triple_price,
//       this.status,
//       this.order,
//       this.programsResponse);
//   factory TourResponse.fromJson(Map<String,dynamic> json)=>_$TourResponseFromJson(json);
//   Map<String, dynamic> toJson()=> _$TourResponseToJson(this);
//
// }
