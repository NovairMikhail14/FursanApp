import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/features/home/data/response/gallery_response.dart';

import '../../../../utils/local_storage/cach_keys.dart';
import '../../../../utils/local_storage/cache_helper.dart';

abstract class LocalHomeDataSources{
  Future<Unit> cacheGalleryData({required GalleryResponse model});
  Future<GalleryResponse> getGalleryData();

}
class LocalHomeDataSourcesImp implements LocalHomeDataSources{
  @override
  Future<Unit> cacheGalleryData({required GalleryResponse model}) async{
    final String cachedTours = await jsonEncode(model.toJson());
    await PrefService.putString(key: CacheKeys.gallery, value: cachedTours);
    return Future.value(unit);
  }

  @override
  Future<GalleryResponse> getGalleryData() async{
    final  jsonString= await PrefService.getString(key: CacheKeys.gallery);
   if(jsonString!=null){
     final json=await jsonDecode(jsonString) ;
     return GalleryResponse.fromJson(json);
   }else{
     throw CacheFailure();
   }
  }
 }