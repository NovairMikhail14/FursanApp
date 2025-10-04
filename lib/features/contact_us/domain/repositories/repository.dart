import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/contact_us/domain/models/contact_us_model.dart';

abstract class ContactUsRepository {
  Future<Either<Failure, ContactUsModel>> sendContactUsForm(
      ContactUsRequest contactUsRequest);
}
