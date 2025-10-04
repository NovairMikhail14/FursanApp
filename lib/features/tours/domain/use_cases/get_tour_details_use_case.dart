import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/tours/domain/model/tour_details_model.dart';
import 'package:fursan_travel_app/features/tours/domain/repositories/repositories.dart';
class GetToursDetailsInput{
  String slug;
  GetToursDetailsInput(this.slug);
}
class GetTourDetailsUseCase implements  BaseUseCase<GetToursDetailsInput,TourDetailsModel>{
  final ToursRepository repository;
  const GetTourDetailsUseCase(this.repository);
  Future<Either<Failure, TourDetailsModel >> call(GetToursDetailsInput getToursDetailsInput) {
    return repository.getTourDetails(GetToursDetailsRequest(getToursDetailsInput.slug));
  }
}
