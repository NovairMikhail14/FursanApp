import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/features/authentication/data/response/authentication_response.dart';
import 'package:fursan_travel_app/utils/local_storage/cach_keys.dart';
import 'package:fursan_travel_app/utils/local_storage/cache_helper.dart';
import '../../../../data/error_handler/failure.dart';

abstract class AuthLocalDataSources {
  Future<Unit> cacheLoginData(UserLoginResponse userLoginResponse);
  Future<UserLoginResponse> getLoginData();
}
/// unneeded classes need to remove it later
class AuthLocalDataSourcesImp implements AuthLocalDataSources {
  @override
  Future<Unit> cacheLoginData(UserLoginResponse userLoginResponse) async {
    PrefService.putString(key: CacheKeys.loginData, value: jsonEncode(userLoginResponse.toJson()));
    return unit;
  }

  @override
  Future<UserLoginResponse> getLoginData() async {
    final jsonString =  PrefService.getString(key: CacheKeys.loginData);
    if (jsonString != null) {
      final jsonMap  = jsonDecode(jsonString);
      return await UserLoginResponse.fromJson(jsonMap);
    } else {
      throw CacheFailure();
    }
  }
}
