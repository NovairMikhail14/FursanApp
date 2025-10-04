import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/notifications/data/data_sources/local_data_sources.dart';
import 'package:fursan_travel_app/features/notifications/data/mapper/notification_mapper.dart';
import 'package:fursan_travel_app/features/notifications/domain/models/notification_model.dart';
import '../../domain/repositories/repository.dart';
import '../data_sources/remote_data_sources.dart';

class NotificationRepositoryImp implements NotificationRepository {
  final NotificationRemoteDataSources _remote;
  final NotificationLocalDataSources _local;
  final NetworkInfo _networkInfo;
  const NotificationRepositoryImp(this._remote, this._local, this._networkInfo);

  // @override
  // Future<Either<Failure, NotificationModel>> getNotifications() async {
  //   if (await _networkInfo.isConnected) {
  //     try {
  //       final model = await _remote.getNotificationData();
  //       return right(model.toDomain());
  //     } on ServerFailure {
  //       return Left(ServerFailure(
  //           message: "============== server Failure ===================="));
  //     }
  //   } else {
  //     try {
  //       final model = await _local.getNotificationData();
  //       return right(model.toDomain());
  //     } on CacheFailure {
  //       return left(CacheFailure());
  //     }
  //   }
  // }

  @override
  Future<Either<Failure, NotificationListModel>> getNotificationList(NotificationListRequest notificationListRequest) async {
    if (await _networkInfo.isConnected) {
      try {
        final model = await _remote.getNotificationListData(notificationListRequest);
        return right(model.NotificationResponseList.map((e) => e.toDomain(),).toList() as NotificationListModel);
      } on ServerFailure {
        return Left(ServerFailure(
            message: "============== server Failure ===================="));
      }
    } else {
      try {
        final model = await _local.getNotificationListData();
        return right(model.NotificationResponseList.map((e) => e.toDomain(),).toList() as NotificationListModel);
      } on CacheFailure {
        return left(CacheFailure());
      }
    }
  }
  
  @override
  Future<Either<Failure, NotificationModel>> getNotifications(NotificationRequest notificationRequest) {
    // TODO: implement getNotifications
    throw UnimplementedError();
  }
  
}
