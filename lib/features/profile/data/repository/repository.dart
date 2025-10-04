import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/profile/data/mapper/profile_mapper.dart';
import 'package:fursan_travel_app/features/profile/domain/models/profile_data_model.dart';
import 'package:intl/intl.dart';
import '../../domain/repository/repository.dart';
import '../data_sources/loca_data_sources.dart';
import '../data_sources/remote_data_sources.dart';

class ProfileRepositoryImp implements ProfileRepository {
  final NetworkInfo networkInfo;
  final ProfileRemoteDataSources remote;
  final ProfileLocalDataSources local;
  const ProfileRepositoryImp(
      {required this.local, required this.remote, required this.networkInfo});

  @override
  Future<Either<Failure, ProfileDataModel>> getProfileData(ProfileDataRequest profileDataRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final profileModel = await remote.getProfileData(profileDataRequest);
        local.cahceProfileData(json: profileModel.toJson());
        return right(profileModel.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "=============== Server Failure =============="));
      }
    } else {
      try {
        final profileModel = await local.getProfileData();
        return right(profileModel.toDomain());
      } on CacheFailure {
        return left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, DeleteAccountModel>> getDeleteAccount(DeleteAccountRequest deleteAccountRequest)  async {
    if (await networkInfo.isConnected) {
      try {
        final profileModel = await remote.deleteAccount(deleteAccountRequest);
        local.cahceProfileData(json: profileModel.toJson());
        return right(profileModel.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "=============== Server Failure =============="));
      }
    } else {
      try {
        final profileModel = await local.getDeleteAccount();
        return right(profileModel.toDomain());
      } on CacheFailure {
        return left(CacheFailure());
      }
    }
  }

}
