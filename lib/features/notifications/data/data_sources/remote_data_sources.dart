import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/notifications/data/response/notification_response.dart';


abstract class NotificationRemoteDataSources {
  // Future<NotificationResponse> getNotificationData();
  Future<NotificationListResponse> getNotificationListData(NotificationListRequest notificationRequest);

}

class NotificationRemoteDataSourcesImp
    implements NotificationRemoteDataSources {
  AppServiceClient _appServiceClient;

   NotificationRemoteDataSourcesImp(this._appServiceClient);

  // @override
  // Future<NotificationResponse> getNotificationData() async {
  //   return await _appServiceClient.getNotificationData();
  // }

  @override
  Future<NotificationListResponse> getNotificationListData(NotificationListRequest notificationRequest)async {
    return await _appServiceClient.getNotificationListData();
  }

}
