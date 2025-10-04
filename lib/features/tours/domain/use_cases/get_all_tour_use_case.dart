import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/tours/domain/model/all_tours_model.dart';
import 'package:fursan_travel_app/features/tours/domain/repositories/repositories.dart';
class GetAllToursInput{}


class GetAllTourUseCase implements BaseUseCase<GetAllToursInput,List<TourModel>>{
  final ToursRepository repository;
  const GetAllTourUseCase(this.repository);
  Future<Either<Failure, List<TourModel> >> call(GetAllToursInput getAllToursInput) {
    return repository.getAllTours(GetAllToursRequest() );
  }
}
