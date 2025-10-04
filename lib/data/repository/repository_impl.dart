// import 'package:dartz/dartz.dart';
// import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
// import 'package:fursan_travel_app/data/data_source/remote_data_source.dart';
// import 'package:fursan_travel_app/data/error_handler/failure.dart';
// import 'package:fursan_travel_app/data/mapper/login_mapper.dart';
// import 'package:fursan_travel_app/data/mapper/tour_mapper.dart';
// import 'package:fursan_travel_app/data/mapper/visa_mapper.dart';
// import 'package:fursan_travel_app/data/requstes/requests.dart';
// import 'package:fursan_travel_app/domain/models/authentication/authentication.dart';
// import 'package:fursan_travel_app/domain/models/visa/visa_model.dart';
// import 'package:fursan_travel_app/domain/repository/repository.dart';
//
// import '../../domain/models/tour/tour_model.dart';
//
// class RepositoryImpl implements Repository {
//   RemoteDataSource _remoteDataSource;
//   NetworkInfoImpl _networkInfoImpl;
//
//   RepositoryImpl(this._remoteDataSource, this._networkInfoImpl);
//
//   @override
//   Future<Either<Failure, List<Tour>>> getAllTours(
//       GetAllToursRequest getAllToursRequest) async {
//     if (await _networkInfoImpl.isConnected) {
//       try {
//         final response =
//             await _remoteDataSource.getAllTours(getAllToursRequest);
//         final allTours = response.map((e) => e.toDomain(),).toList();
//         return Right(allTours);
//       } catch (error) {
//         return Left(ErrorHandler.handle(error));
//       }
//     } else {
//       return Left(NetworkFailure());
//     }
//   }
//
//   @override
//   Future<Either<Failure, List<Visa>>> getAllVisas(
//       GetAllVisasRequest getAllVisasRequest) async {
//     if (await _networkInfoImpl.isConnected) {
//       try {
//         final response =
//             await _remoteDataSource.getAllVisas(getAllVisasRequest);
//         final allVisa = response.map((e) => e.toDomain(),).toList();
//         return Right(allVisa);
//       } catch (error) {
//         return Left(ErrorHandler.handle(error));
//       }
//     } else {
//       return Left(NetworkFailure());
//     }
//   }
//
//
//   @override
//   Future<Either<Failure, Visa>> getVisaDetails(
//       GetVisaDetailsRequest getVisaDetailsRequest) async {
//     if (await _networkInfoImpl.isConnected) {
//       try {
//         final response =
//             await _remoteDataSource.getVisaDetails(getVisaDetailsRequest);
//         return Right(response.toDomain());
//       } catch (error) {
//         return Left(ErrorHandler.handle(error));
//       }
//     } else {
//       return Left(NetworkFailure());
//     }
//   }
//
//   @override
//   Future<Either<Failure, Authentication>> login(
//       LoginRequest loginRequest) async {
//     if (await _networkInfoImpl.isConnected) {
//       try {
//         final response = await _remoteDataSource.login(loginRequest);
//         return Right(response.toDomain());
//       } catch (error) {
//         return Left(ErrorHandler.handle(error));
//       }
//     } else {
//       return Left(NetworkFailure());
//     }
//   }
//
//   @override
//   Future<Either<Failure, Tour>> getToursDetails(GetToursDetailsRequest getToursDetailsRequest) async {
//     if (await _networkInfoImpl.isConnected) {
//       try {
//         final response =
//             await _remoteDataSource.getToursDetails(getToursDetailsRequest);
//         return Right(response.toDomain());
//       } catch (error) {
//         return Left(ErrorHandler.handle(error));
//       }
//     } else {
//       return Left(NetworkFailure());
//     }
//   }
// }
