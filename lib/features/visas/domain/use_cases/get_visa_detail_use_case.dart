import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/visas/domain/model/visa_details_model.dart';
import 'package:fursan_travel_app/features/visas/domain/repositories/repository.dart';

class GetVisaDetailsInput{
  String slug;
  GetVisaDetailsInput(this.slug);
}
class GetVisaDetailUseCase implements BaseUseCase<GetVisaDetailsInput,VisaDetailsModel>{
  final VisasRepository _repository;
  const GetVisaDetailUseCase(this._repository);

  Future<Either<Failure, VisaDetailsModel>> call(GetVisaDetailsInput getVisaDetailsInput) {
    return _repository.getVisaDetails(GetVisaRequest(getVisaDetailsInput.slug));
  }
}
