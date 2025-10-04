import 'package:json_annotation/json_annotation.dart';
part 'all_tours_response.g.dart';

@JsonSerializable()
class AllToursResponse {
  List<TourResponse> tours;
  AllToursResponse(this.tours);
    factory AllToursResponse.fromJson(Map<String, dynamic> json) =>_$AllToursResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$AllToursResponseToJson(this);
}
@JsonSerializable()
class TourResponse {
    @JsonKey(name: 'id')
  int? id;
    @JsonKey(name: 'slug')
  String? slug;
    @JsonKey(name: 'name_en')
  String? nameEn;
    @JsonKey(name: 'name_ar')
  String? nameAr;
    @JsonKey(name: 'description_en')
  String? descriptionEn;
    @JsonKey(name: 'description_ar')
  String? descriptionAr;
    @JsonKey(name: 'status')
  String? status;
    @JsonKey(name: 'image_id')
  int? imageId;
    @JsonKey(name: 'created_at')
  String? createdAt;
    @JsonKey(name: 'updated_at')
  String? updatedAt;
    @JsonKey(name: 'image')
  String? images;

  TourResponse(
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
  factory TourResponse.fromJson(Map<String, dynamic> json) =>_$TourResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$TourResponseToJson(this);
}

