import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/visas/domain/model/all_visas_model.dart';
import 'package:fursan_travel_app/features/visas/domain/model/visa_details_model.dart';

abstract class VisasRepository {
  Future<Either<Failure, List<VisaDetailsModel>>> getAllVisas(GetAllVisasRequest getAllVisasRequest);
  Future<Either<Failure, VisaDetailsModel>> getVisaDetails(
       GetVisaRequest getVisaRequest);
  Future<Either<Failure, MakeVisaReservationModel>> makeVisaReservation(
       PostVisaReservationsRequest postVisaReservationsRequest);
}
