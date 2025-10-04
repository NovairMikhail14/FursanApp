import 'dart:convert';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/features/tours/data/response/all_tours_response.dart';
import 'package:fursan_travel_app/features/tours/data/response/tour_details_response.dart';
import '../../../../utils/local_storage/cach_keys.dart';
import '../../../../utils/local_storage/cache_helper.dart';

abstract class ToursLocalDataSources {
  /// Tour Functions
  Future<Unit> cacheAllTours({required List<TourResponse> Tours});
  Future<Unit> cacheTourDetails({required TourDetailsResponse tourDetails});
  Future<List<TourResponse>> getAllTours();
  Future<TourDetailsResponse> getTourDetail();
}

class ToursLocalDataSourcesImp implements ToursLocalDataSources {
  @override
  Future<Unit> cacheAllTours({required List<TourResponse> Tours}) async {
    final String cachedTours = await jsonEncode(Tours.toString());
    await PrefService.putString(key: CacheKeys.allTours, value: cachedTours);
    return Future.value(unit);
  }

  @override
  Future<Unit> cacheTourDetails({required TourDetailsResponse tourDetails }) async {
    final String cachedTDetails = jsonEncode(tourDetails.toString());
    await PrefService.putStringbyString(
        key: CacheKeys.tourDetails.name, value: cachedTDetails);
    return Future.value(unit);
  }

  @override
  Future<List<TourResponse>> getAllTours() async {
    final jsonString = await PrefService.getString(key: CacheKeys.allTours);
    if (jsonString != null) {
      final json = jsonDecode(jsonString) as List;
      return json.map((e) => TourResponse.fromJson(e)).toList();;
    } else {
      throw CacheFailure();
    }
  }

  @override
  Future<TourDetailsResponse> getTourDetail() async {
    final jsonString = await PrefService.getStringByString(key: CacheKeys.tourDetails.name);
    if (jsonString != null) {

      final jsons = await json.decode(jsonString!);
      return TourDetailsResponse.fromJson(jsons);
    } else {
      throw CacheFailure();
    }
  }
}
