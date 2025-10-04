part of 'notifications_cubit.dart';

@immutable
sealed class NotificationsState {}

final class NotificationsLoading extends NotificationsState {}

final class NotificationsSuccess extends NotificationsState {
  final NotificationListModel notificationListModel;
  NotificationsSuccess( this.notificationListModel);
}

final class NotificationsFailure extends NotificationsState {}
