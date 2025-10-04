import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/tours/data/data_sources/local_data_sources.dart';
import 'package:fursan_travel_app/features/tours/data/data_sources/remote_data_sources.dart';
import 'package:fursan_travel_app/features/tours/data/mapper/tour_mapper.dart';
import 'package:fursan_travel_app/features/tours/domain/model/all_tours_model.dart';
import 'package:fursan_travel_app/features/tours/domain/model/reservation_tour_model.dart';
import 'package:fursan_travel_app/features/tours/domain/model/tour_details_model.dart';
import '../../domain/repositories/repositories.dart';

class ToursRepositoryImp extends ToursRepository {
  final ToursLocalDataSources local;
  final ToursRemoteDataSources remote;
  final NetworkInfo networkInfo;

  ToursRepositoryImp(
      {required this.local, required this.remote, required this.networkInfo});

  @override
  Future<Either<Failure, List<TourModel>>> getAllTours(GetAllToursRequest getAllToursRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final allToursModel = await remote.getAllTours(getAllToursRequest);
        await local.cacheAllTours(Tours: allToursModel);
        return Right(allToursModel.map((e) => e.toDomain(),).toList());
      } on ServerFailure {
        return left(ServerFailure(
            message: "=============== server failure ================"));
      }
    } else {
      try {
        final allToursModel = await local.getAllTours();
        return right(allToursModel.map((e) => e.toDomain(),).toList());
      } on CacheFailure {
        return left(CacheFailure());      }
    }
  }

  @override
  Future<Either<Failure, TourDetailsModel>> getTourDetails(
      GetToursDetailsRequest getToursDetailsRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final tourDetailsModel = await remote.getTourDetails(getToursDetailsRequest);
        await local.cacheTourDetails(
            tourDetails: tourDetailsModel);
        return right(tourDetailsModel.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "=============== server failure ================"));
      }
    } else {
      try {
        final tourDetailsModel = await local.getTourDetail();
        return right(tourDetailsModel.toDomain());
      } on CacheFailure {
        return left(CacheFailure());      }
    }
  }

  @override
  Future<Either<Failure, ReservationTourModel>> makeTourReservation(
      PostToursReservationsRequest postToursReservationsRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final makeReservationModel = await remote.makeReservationTour(postToursReservationsRequest);
        return right(makeReservationModel.toDomain());
      } on ServerFailure {
        return left(
            ServerFailure(message: "================== serverFailur========="));
      }
    } else {
      return left(CacheFailure());
    }
  }
}
