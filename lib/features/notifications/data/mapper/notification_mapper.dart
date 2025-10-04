import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/notifications/data/response/notification_response.dart';
import 'package:fursan_travel_app/features/notifications/domain/models/notification_model.dart';

extension NotificationResponseMapper on NotificationResponse {
  NotificationModel toDomain() {
    return NotificationModel(
      this.id.orZeroNum(),
      this.titleEn.orEmpty(),
      this.titleAr.orEmpty(),
      this.nameEn ?? "", // keep dynamic but fallback to empty string
      this.nameAr ?? "",
      this.messageEn.orEmpty(),
      this.messageAr.orEmpty(),
      this.type.orEmpty(),
      this.seen.orEmpty(),
      this.createdAt.orEmpty(),
      this.updatedAt.orEmpty(),
    );
  }
}