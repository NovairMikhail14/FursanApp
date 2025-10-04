import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/contact_us/data/response/contact_us_response.dart';
import 'package:fursan_travel_app/features/contact_us/domain/models/contact_us_model.dart';

extension ContactUsResponseMapper on ContactUsResponse {
  ContactUsModel toDomain() {
    return ContactUsModel(
      this.status.orEmpty(),
    );
  }
}