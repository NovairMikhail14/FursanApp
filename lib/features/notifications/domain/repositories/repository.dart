import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/notifications/domain/models/notification_model.dart';

abstract class NotificationRepository {
  Future<Either<Failure, NotificationModel>> getNotifications(NotificationRequest notificationRequest);
  Future<Either<Failure, NotificationListModel>> getNotificationList(NotificationListRequest notificationListRequest);

}
