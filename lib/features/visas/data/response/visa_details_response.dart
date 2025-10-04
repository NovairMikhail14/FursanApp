import 'package:json_annotation/json_annotation.dart';
part 'visa_details_response.g.dart';

@JsonSerializable()
class VisaDetailsResponse {
  VisaDetailsResponse(
    this.id,
    this.slug,
    this.titleEn,
    this.titleAr,
    this.typeEn,
    this.typeAr,
    this.workDurationEn,
    this.workDurationAr,
    this.stayDurationEn,
    this.stayDurationAr,
    this.validDurationEn,
    this.validDurationAr,
    this.price,
    this.rquirementsAr,
    this.rquirementsEn,
    this.notesAr,
    this.notesEn,
    this.imageName,
      this.status_ar,
      this.status_en
  );
    @JsonKey(name: 'visa_id')
  String? id;
    @JsonKey(name: 'slug')
  String? slug;
    @JsonKey(name: 'title_en')
  String? titleEn;
    @JsonKey(name: 'title_ar')
  String? titleAr;
    @JsonKey(name: 'type_en')
  String? typeEn;
    @JsonKey(name: 'type_ar')
  String? typeAr;
    @JsonKey(name: 'work_duration_days_en')
  String? workDurationEn;
    @JsonKey(name: 'work_duration_days_ar')
  String? workDurationAr;
    @JsonKey(name: 'stay_duration_days_en')
  String? stayDurationEn;
    @JsonKey(name: 'stay_duration_days_ar')
  String? stayDurationAr;
    @JsonKey(name: 'visa_validity_days_en')
  String? validDurationEn;
    @JsonKey(name: 'visa_validity_days_ar')
  String? validDurationAr;
    @JsonKey(name: 'price')
  String? price;
    @JsonKey(name: 'rquirements_ar')
  String? rquirementsAr;
    @JsonKey(name: 'rquirements_en')
  String? rquirementsEn;
    @JsonKey(name: 'notes_ar')
  String? notesAr;
    @JsonKey(name: 'notes_en')
  String? notesEn;
    @JsonKey(name: 'image')
  String? imageName;
  @JsonKey(name: "status_en")
  String? status_en;
  @JsonKey(name: "status_ar")
  String? status_ar;
  factory VisaDetailsResponse.fromJson(Map<String, dynamic> json) =>_$VisaDetailsResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$VisaDetailsResponseToJson(this);
}
@JsonSerializable()
class MakeVisaReservationResponse{
  MakeVisaReservationResponse();
  factory MakeVisaReservationResponse.fromJson(Map<String, dynamic> json) =>_$MakeVisaReservationResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$MakeVisaReservationResponseToJson(this);

}