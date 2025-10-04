import 'package:json_annotation/json_annotation.dart';
part 'contact_us_response.g.dart';

@JsonSerializable()
class ContactUsResponse {
  @JsonKey(name: 'stauts')
  String? status;
  ContactUsResponse(
    this.status) ;
  factory ContactUsResponse.fromJson(Map<String, dynamic> json) =>_$ContactUsResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$ContactUsResponseToJson(this);
}
