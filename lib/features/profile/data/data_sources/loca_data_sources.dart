import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/features/profile/data/response/profile_data_model.dart';
import 'package:fursan_travel_app/utils/local_storage/cach_keys.dart';
import '../../../../utils/local_storage/cache_helper.dart';

abstract class ProfileLocalDataSources {
  Future<Unit> cahceProfileData({required Map<String, dynamic> json});
  Future<ProfileDataResponse> getProfileData();
  Future<Unit> cahceDeleteAccount({required Map<String, dynamic> json});
  Future<DeleteAccountResponse> getDeleteAccount();
}

class ProfileLocalDataSourcesImp implements ProfileLocalDataSources {
  @override
  Future<Unit> cahceProfileData({required Map<String, dynamic> json}) async {
    final jsonString = jsonEncode(json);
    PrefService.putString(key: CacheKeys.profile, value: jsonString);
    return Future.value(unit);
  }

  @override
  Future<ProfileDataResponse> getProfileData() async {
    final josnString = PrefService.getString(key: CacheKeys.profile);
    if (josnString != null) {
      final decodedJson = jsonDecode(josnString);
      return ProfileDataResponse.fromJson(decodedJson);
    } else {
      throw CacheFailure();
    }
  }

  @override
  Future<Unit> cahceDeleteAccount({required Map<String, dynamic> json}) {
    final jsonString = jsonEncode(json);
    PrefService.putString(key: CacheKeys.deleteAccount, value: jsonString);
    return Future.value(unit);
  }

  @override
  Future<DeleteAccountResponse> getDeleteAccount() async {
    final josnString = PrefService.getString(key: CacheKeys.deleteAccount);
    if (josnString != null) {
      final decodedJson = jsonDecode(josnString);
      return  await DeleteAccountResponse.fromJson(decodedJson);
    } else {
      throw CacheFailure();
    }
  }
}
