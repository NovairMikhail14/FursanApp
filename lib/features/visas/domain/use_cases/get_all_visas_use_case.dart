import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/visas/domain/model/all_visas_model.dart';
import 'package:fursan_travel_app/features/visas/domain/model/visa_details_model.dart';
import 'package:fursan_travel_app/features/visas/domain/repositories/repository.dart';

class GetAllVisasInput{}

class GetAllVisasUsecase implements BaseUseCase<GetAllVisasInput,List<VisaDetailsModel>> {
  final VisasRepository repository;
  const GetAllVisasUsecase(this.repository);

  Future<Either<Failure, List<VisaDetailsModel>>> call(GetAllVisasInput input) {
    return repository.getAllVisas(GetAllVisasRequest());
  }
}
