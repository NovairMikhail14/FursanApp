import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/tours/domain/model/reservation_tour_model.dart';
import 'package:fursan_travel_app/features/tours/domain/repositories/repositories.dart';
class PostToursReservationsInput{
  int tourId;
  String name;
  String email;
  String phone;
  String date;
  String adult;
  String child;
  String adults;
  PostToursReservationsInput(this.tourId,this.name,this.email,
  this.phone,this.date,this.adult,this.child,this.adults);
} 
class MakeReservationUseCase implements BaseUseCase<PostToursReservationsInput,ReservationTourModel>{
  final ToursRepository repository;
  const MakeReservationUseCase(this.repository);
  Future<Either<Failure, ReservationTourModel>> call(PostToursReservationsInput postToursReservationsInput) {
    return repository.makeTourReservation( PostToursReservationsRequest(postToursReservationsInput.tourId, postToursReservationsInput.name, postToursReservationsInput.email, postToursReservationsInput.phone, postToursReservationsInput.date, postToursReservationsInput.adult, postToursReservationsInput.child, postToursReservationsInput.adults));
  }
}
