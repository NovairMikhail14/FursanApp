class NotificationModel {
  num id;
  String titleEn;
  String titleAr;
  dynamic nameEn;
  dynamic nameAr;
  String messageEn;
  String messageAr;
  String type;
  String seen;
  String createdAt;
  String updatedAt;

  NotificationModel(
      this.id,
      this.titleEn,
      this.titleAr,
      this.nameEn,
      this.nameAr,
      this.messageEn,
      this.messageAr,
      this.type,
      this.seen,
      this.createdAt,
      this.updatedAt);
}
class NotificationListModel {
  List<NotificationModel> NotificationList;
  NotificationListModel(this.NotificationList);
}