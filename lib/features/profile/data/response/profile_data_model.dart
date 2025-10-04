import 'package:json_annotation/json_annotation.dart';
part 'profile_data_model.g.dart';

@JsonSerializable()
class ProfileDataResponse {
    @JsonKey(name: 'id')
  num? id;
    @JsonKey(name: 'first_name')
  String? firstName;
    @JsonKey(name: 'last_name')
  String? lastName;
    @JsonKey(name: 'email')
  String? email;
    @JsonKey(name: 'status')
  String? status;
    @JsonKey(name: 'featured_image_id')
  dynamic featuredImageId;
    @JsonKey(name: 'role')
  String? role;
    @JsonKey(name: 'deleted_at')
  dynamic deletedAt;
    @JsonKey(name: 'created_at')
  String? createdAt;
    @JsonKey(name: 'updated_at')
  String? updatedAt;

  ProfileDataResponse(this.id, this.firstName, this.lastName, this.email,
      this.status, this.featuredImageId, this.role, this.deletedAt,
      this.createdAt, this.updatedAt);
  factory ProfileDataResponse.fromJson(Map<String, dynamic> json) =>_$ProfileDataResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$ProfileDataResponseToJson(this);
}
@JsonSerializable()
class DeleteAccountResponse {
  DeleteAccountResponse(
      this.delete);
  @JsonKey(name: 'delete')
  String? delete;
  factory DeleteAccountResponse.fromJson(Map<String, dynamic> json) =>_$DeleteAccountResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$DeleteAccountResponseToJson(this);
}