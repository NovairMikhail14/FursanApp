import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/visas/data/data_sources/local_data_sources.dart';
import 'package:fursan_travel_app/features/visas/data/data_sources/remote_data_scources.dart';
import 'package:fursan_travel_app/features/visas/data/mapper/visa_mapper.dart';
import 'package:fursan_travel_app/features/visas/domain/model/all_visas_model.dart';
import 'package:fursan_travel_app/features/visas/domain/model/visa_details_model.dart';
import 'package:fursan_travel_app/features/visas/domain/repositories/repository.dart';


class VisasRepositoryImp implements VisasRepository {
  VisasRemoteDataSources remote;
  VisasLocalDataSources local;
  NetworkInfo networkInfo;
  VisasRepositoryImp(
      {required this.networkInfo, required this.local, required this.remote});

  /// get all visas
  @override
  Future<Either<Failure, List<VisaDetailsModel>>> getAllVisas(GetAllVisasRequest getAllVisasRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final allVisasModel = await remote.getAllVisas(getAllVisasRequest);
        await local.cacheAllVisas(allVisas: allVisasModel);
        return right(allVisasModel.map((e) => e.toDomain(),).toList());
      } on ServerFailure {
        return left(ServerFailure(
            message: "================ server Failure=============="));
      }
    } else {
      try {
        final allVisasModel = await local.getAllVisas();
        return right(allVisasModel.map((e) => e.toDomain(),).toList());
      } on CacheFailure {
        return left(CacheFailure());
      }
    }
  }

  /// get visa details
  @override
  Future<Either<Failure, VisaDetailsModel>> getVisaDetails(GetVisaRequest getVisaRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final visaDetailsModel = await remote.getVisaDetails( getVisaRequest);
        await local.cacheVisaDetails(visaDetails: visaDetailsModel);
        return right(visaDetailsModel.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "================ server Failure=============="));
      }
    } else {
      try {
        final visaDetailsModel = await local.getVisaDetails();
        return right(visaDetailsModel.toDomain());
      } on CacheFailure {
        return left(CacheFailure());
      }
    }
  }
  
  @override
  Future<Either<Failure, MakeVisaReservationModel>> makeVisaReservation(PostVisaReservationsRequest postVisaReservationsRequest) async {
      if (await networkInfo.isConnected) {
      try {
        final makeVisaReservationResponse =
            await remote.makeVisaReservation( postVisaReservationsRequest);
        return right(makeVisaReservationResponse.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "================ server Failure=============="));
      }
    } else {
      return left(CacheFailure());
    }
  }
}
