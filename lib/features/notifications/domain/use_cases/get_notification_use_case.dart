import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/notifications/domain/models/notification_model.dart';
import '../repositories/repository.dart';
class NotificationInput{}
class NotificationListInput{}

class GetNotificationUseCase implements BaseUseCase<NotificationInput,NotificationModel>{
  final NotificationRepository _notificationRepository;
  const GetNotificationUseCase(this._notificationRepository);
  
  @override
  Future<Either<Failure, NotificationModel>> call(NotificationInput input)  async {
    return await _notificationRepository.getNotifications(NotificationRequest()  );
  }
}
class GetNotificationListUseCase implements BaseUseCase<NotificationListInput,NotificationListModel>{
  final NotificationRepository _notificationRepository;
  const GetNotificationListUseCase(this._notificationRepository);
  
  @override
  Future<Either<Failure, NotificationListModel>> call(NotificationListInput input) async {
    return await  _notificationRepository.getNotificationList(NotificationListRequest() );
  }


}