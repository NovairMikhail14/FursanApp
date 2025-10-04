import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/authentication/data/response/authentication_response.dart';

abstract class AuthRemoteDataSources {
  Future<UserLoginResponse> login(LoginRequest loginRequest);
  Future<LogOutResponse> logOut();
  Future<UserSignUpResponse> singUp(SingUpRequest singUpRequest);
}

class AuthRemoteDataSourcesImp implements AuthRemoteDataSources {
  final AppServiceClient  _appServiceClient;
  const AuthRemoteDataSourcesImp(this._appServiceClient);

  @override
  Future<LogOutResponse> logOut() async {
    return await _appServiceClient.logOut();
  }

  @override
  Future<UserLoginResponse> login(LoginRequest loginRequest) async{
    return  _appServiceClient.login(loginRequest.email,loginRequest.password);
  }

  @override
  Future<UserSignUpResponse> singUp(SingUpRequest singUpRequest) async {
   return await _appServiceClient.singUp(
  singUpRequest.firstName,
  singUpRequest.lastName,
  singUpRequest.email,
  singUpRequest.password,
   );
  }
}
