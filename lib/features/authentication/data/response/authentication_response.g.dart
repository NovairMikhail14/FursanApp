// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'authentication_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogOutResponse _$LogOutResponseFromJson(Map<String, dynamic> json) =>
    LogOutResponse(
      json['stauts'] as bool?,
    );

Map<String, dynamic> _$LogOutResponseToJson(LogOutResponse instance) =>
    <String, dynamic>{
      'stauts': instance.status,
    };

UserLoginResponse _$UserLoginResponseFromJson(Map<String, dynamic> json) =>
    UserLoginResponse(
      json['message'] as String?,
      json['token'] as String?,
    );

Map<String, dynamic> _$UserLoginResponseToJson(UserLoginResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'token': instance.token,
    };

UserSignUpResponse _$UserSignUpResponseFromJson(Map<String, dynamic> json) =>
    UserSignUpResponse(
      json['stauts'] as String?,
      json['token'] as String?,
      json['user'] == null
          ? null
          : UserResponse.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserSignUpResponseToJson(UserSignUpResponse instance) =>
    <String, dynamic>{
      'stauts': instance.status,
      'token': instance.token,
      'user': instance.user,
    };

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) => UserResponse(
      json['first_name'] as String?,
      json['last_name'] as String?,
      json['email'] as String?,
      json['status'] as String?,
      json['role'] as String?,
      json['updated_at'] as String?,
      json['created_at'] as String?,
      (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserResponseToJson(UserResponse instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'status': instance.status,
      'role': instance.role,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };
