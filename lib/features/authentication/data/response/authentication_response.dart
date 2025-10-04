import 'package:json_annotation/json_annotation.dart';
part 'authentication_response.g.dart';
@JsonSerializable()
class LogOutResponse {

  @JsonKey(name: 'stauts')
  final bool? status;
  LogOutResponse(this.status);
  factory LogOutResponse.fromJson(Map<String, dynamic> json) =>_$LogOutResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$LogOutResponseToJson(this);
}
@JsonSerializable()
class UserLoginResponse {
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'token')
  final String? token;
  UserLoginResponse(this.message, this.token);
  factory UserLoginResponse.fromJson(Map<String, dynamic> json) =>_$UserLoginResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$UserLoginResponseToJson(this);
}
@JsonSerializable()
class UserSignUpResponse {
  UserSignUpResponse(this.status, this.token, this.user);
  @JsonKey(name: 'stauts')
  String? status;
  @JsonKey(name: 'token')
  String? token;
  @JsonKey(name:'user' )
  UserResponse? user;
  factory UserSignUpResponse.fromJson(Map<String, dynamic> json) =>_$UserSignUpResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$UserSignUpResponseToJson(this);
}
@JsonSerializable()
class UserResponse {
  UserResponse(this.firstName, this.lastName, this.email, this.status,
      this.role, this.updatedAt, this.createdAt, this.id);
  @JsonKey(name:'first_name' )
  String? firstName;
  @JsonKey(name:'last_name' )
  String? lastName;
  @JsonKey(name:'email' )
  String? email;
  @JsonKey(name:'status' )
  String? status;
  @JsonKey(name:'role' )
  String? role;
  @JsonKey(name:'updated_at' )
  String? updatedAt;
  @JsonKey(name:'created_at' )
  String? createdAt;
  @JsonKey(name:'id' )
  int? id;
  factory UserResponse.fromJson(Map<String, dynamic> json) =>_$UserResponseFromJson(json);
  Map<String, dynamic> toJson()=> _$UserResponseToJson(this);
}
