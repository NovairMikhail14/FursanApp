import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/visas/domain/model/all_visas_model.dart';
import 'package:fursan_travel_app/features/visas/domain/model/visa_details_model.dart';
import 'package:fursan_travel_app/features/visas/domain/repositories/repository.dart';
import 'package:fursan_travel_app/features/visas/domain/use_cases/get_all_visas_use_case.dart';
class PostVisaReservationsInput{
  String visaId;
  String firstName;
  String lastName;
  String peopleCount;
  String phone;
  PostVisaReservationsInput(this.visaId,this.firstName,this.lastName,this.peopleCount,
  this.phone);
}

class MakeVisaReservationUseCase implements BaseUseCase<PostVisaReservationsInput,MakeVisaReservationModel>{
  final VisasRepository _repository;
  const MakeVisaReservationUseCase(this._repository);
  Future<Either<Failure, MakeVisaReservationModel>> call(
       PostVisaReservationsInput postVisaReservationsInput) async {
    return await _repository.makeVisaReservation(PostVisaReservationsRequest(postVisaReservationsInput.visaId, postVisaReservationsInput.firstName, postVisaReservationsInput.lastName, postVisaReservationsInput.peopleCount, postVisaReservationsInput.phone));
  }
}
