import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/features/hotels/Data/response/hotel_response.dart';
import 'package:fursan_travel_app/utils/local_storage/cach_keys.dart';
import 'package:fursan_travel_app/utils/local_storage/cache_helper.dart';

abstract class HotelLocalDatasource {
  Future<Unit> cacheAllHotels({required AllHotelResponse hotels});
  Future<AllHotelResponse> getAllHotels();


}

class HotelLocalDatasourceImp implements HotelLocalDatasource {
  @override
  Future<Unit> cacheAllHotels({required AllHotelResponse hotels}) async{
    PrefService.putString(key: CacheKeys.allHotels, value: jsonEncode(hotels.toJson()));
    return unit;
  }


  @override
  Future<AllHotelResponse> getAllHotels() async {
    final jsonString =  PrefService.getString(key: CacheKeys.allHotels);
    if (jsonString != null) {
      final jsonMap  = jsonDecode(jsonString);
      return await AllHotelResponse.fromJson(jsonMap);
    } else {
      throw CacheFailure();
    }
  }

}
