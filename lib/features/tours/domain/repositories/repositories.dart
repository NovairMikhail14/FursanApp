import "package:dartz/dartz.dart";
import "package:fursan_travel_app/data/error_handler/failure.dart";
import "package:fursan_travel_app/data/requstes/requests.dart";
import "package:fursan_travel_app/features/tours/domain/model/all_tours_model.dart";
import "package:fursan_travel_app/features/tours/domain/model/reservation_tour_model.dart";
import "package:fursan_travel_app/features/tours/domain/model/tour_details_model.dart";


abstract class ToursRepository {
  Future<Either<Failure,  List<TourModel>>> getAllTours(GetAllToursRequest getAllToursRequest);
  Future<Either<Failure, TourDetailsModel>> getTourDetails(
      GetToursDetailsRequest getToursDetailsRequest);

  Future<Either<Failure, ReservationTourModel>> makeTourReservation(
      PostToursReservationsRequest postToursReservationsRequest);
}
