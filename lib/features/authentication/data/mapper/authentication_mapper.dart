import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/authentication/data/response/authentication_response.dart';
import 'package:fursan_travel_app/features/authentication/domain/models/authentication_model.dart';

extension LogOutResponseMapper on LogOutResponse {
  LogOutModel toDomain(){
    return LogOutModel(
      this.status ?? false
      );
  }
}

extension UserLoginResponseMapper on UserLoginResponse {
UserLoginModel toDomain(){
  return UserLoginModel(
    this.message.orEmpty(),
    this.token.orEmpty());
}
}

extension UserSignUpResponseMapper on UserSignUpResponse {
UserSignUpModel toDomain(){
  return UserSignUpModel(this.status.orEmpty(), this.token.orEmpty(), this.user?.toDomain()??UserModel("", "", "", "", "", "", "", 0));
}
}

extension UserResponseMapper on UserResponse {

UserModel toDomain(){
  return UserModel(this.firstName.orEmpty(), this.lastName.orEmpty(), this.email.orEmpty(), this.status.orEmpty(), this.role.orEmpty(), this.updatedAt.orEmpty(), this.createdAt.orEmpty(), this.id.orZero());
}
}
