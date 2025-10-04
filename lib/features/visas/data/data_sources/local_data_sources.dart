import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/features/visas/data/response/all_visas_response.dart';
import 'package:fursan_travel_app/features/visas/data/response/visa_details_response.dart';
import 'package:fursan_travel_app/utils/local_storage/cach_keys.dart';
import 'package:fursan_travel_app/utils/local_storage/cache_helper.dart';

abstract class VisasLocalDataSources {
  Future<Unit> cacheAllVisas({required List<VisaDetailsResponse> allVisas});
  Future<Unit> cacheVisaDetails({required VisaDetailsResponse visaDetails});
  Future<List<VisaDetailsResponse>> getAllVisas();
  Future<VisaDetailsResponse> getVisaDetails();
}

class VisasLocalDataSourcesImp implements VisasLocalDataSources {
  @override
  Future<Unit> cacheAllVisas({required List<VisaDetailsResponse> allVisas}) async {
    final cachedVisas = jsonEncode(allVisas.toString());
    await PrefService.putString(key: CacheKeys.allVisas, value: cachedVisas);
    return Future.value(unit);
  }

  @override
  Future<Unit> cacheVisaDetails({required VisaDetailsResponse visaDetails}) async {
    final cachedVisaDetails = jsonEncode(visaDetails.toJson());
    await PrefService.putStringbyString(
        key: CacheKeys.visaDetails.name, value: cachedVisaDetails);
    return Future.value(unit);
  }

  @override
  Future<List<VisaDetailsResponse>> getAllVisas() async {
    final jsonString = await PrefService.getString(key: CacheKeys.allVisas);

    if (jsonString != null) {
      final json = jsonDecode(jsonString) as List;
      return json.map((e) => VisaDetailsResponse.fromJson(e),).toList();
    } else {
      throw CacheFailure();
    }
  }

  @override
  Future<VisaDetailsResponse> getVisaDetails() async {
    final jsonString = await PrefService.getStringByString(key: CacheKeys.visaDetails.name);
    if (jsonString != null) {
      final json = jsonDecode(jsonString);
      return VisaDetailsResponse.fromJson(json);
    } else {
      throw CacheFailure();
    }
  }
}
