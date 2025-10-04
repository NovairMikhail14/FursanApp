import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/features/notifications/data/response/notification_response.dart';
import 'package:fursan_travel_app/utils/local_storage/cach_keys.dart';
import 'package:fursan_travel_app/utils/local_storage/cache_helper.dart';

abstract class NotificationLocalDataSources {
  Future<Unit> cacheNotificationData(
      {required List<Map<String, dynamic>> notificationJsonList});
  Future<NotificationResponse> getNotificationData();
  Future<Unit> cacheNotificationListData(
      {required List<Map<String, dynamic>> notificationJsonList});
  Future<NotificationListResponse> getNotificationListData();
}

class NotificationLocalDataSourcesImp implements NotificationLocalDataSources {
  @override
  Future<Unit> cacheNotificationData(
      {required List<Map<String, dynamic>>  notificationJsonList}) async {
    final stringJson = jsonEncode(notificationJsonList);
    await PrefService.putString(key: CacheKeys.notification, value: stringJson);
    return Future.value(unit);
  }

  @override
  Future<NotificationResponse> getNotificationData() async {
    final jsonString = await PrefService.getString(key: CacheKeys.notification);
    if (jsonString != null) {
      final json = await jsonDecode(jsonString);
      return NotificationResponse.fromJson(json);
    } else {
      throw CacheFailure();
    }
  }

  @override
  Future<Unit> cacheNotificationListData({required List<Map<String, dynamic>> notificationJsonList}) async{
    final stringJson = jsonEncode(notificationJsonList);
    await PrefService.putString(key: CacheKeys.notificationList, value: stringJson);
    return Future.value(unit);
  }

  @override
  Future<NotificationListResponse> getNotificationListData() async {
    final jsonString = await PrefService.getString(key: CacheKeys.notificationList);
    if (jsonString != null) {
      final json = await jsonDecode(jsonString);
      return NotificationListResponse.fromJson(json);
    } else {
      throw CacheFailure();
    }
  }
}
