import 'package:json_annotation/json_annotation.dart';
part 'all_visas_response.g.dart';

@JsonSerializable()
class AllVisasResponse {
  List<VisaResponse>? visas;
  AllVisasResponse({this.visas});
  factory AllVisasResponse.fromJson(Map<String, dynamic> json) =>_$AllVisasResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$AllVisasResponseToJson(this);
}

@JsonSerializable()
class VisaResponse {
  VisaResponse(
    this.id,
    this.slug,
    this.titleEn,
    this.titleAr,
    this.imageName,
  );
  @JsonKey(name: 'id')
  num? id;
  @JsonKey(name: 'slug')
  String? slug;
  @JsonKey(name: 'title_en')
  String? titleEn;
  @JsonKey(name: 'title_ar')
  String? titleAr;
  @JsonKey(name: 'image')
  String? imageName;
  factory VisaResponse.fromJson(Map<String, dynamic> json) =>_$VisaResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$VisaResponseToJson(this);

}

