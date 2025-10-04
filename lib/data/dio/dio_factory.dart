import 'package:dio/dio.dart';
import 'package:fursan_travel_app/data/network/api_constants.dart';
import 'package:fursan_travel_app/utils/local_storage/cach_keys.dart';
import 'package:fursan_travel_app/utils/local_storage/cache_helper.dart';
import '../../generated/l10n.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:flutter/foundation.dart';

class DioFactory {
  Dio dio = Dio();
  Future<Dio> getDio() async{
    dio.options = BaseOptions(
      baseUrl: APIConstant.baseUrl,
      headers: {
        "App-Language": PrefService.getCachedLanguage()?? 'en',
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer ${PrefService.getString(key: CacheKeys.token)}",
      },
      receiveTimeout: APIConstant.APITimeOut,
      sendTimeout: APIConstant.APITimeOut
    );
    if (!kReleaseMode) {
      dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
      ));
    }
    return dio;
  }
}
