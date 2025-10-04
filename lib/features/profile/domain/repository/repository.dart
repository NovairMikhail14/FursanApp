import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/profile/domain/models/profile_data_model.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileDataModel>> getProfileData(ProfileDataRequest profileDataRequest);
  Future<Either<Failure, DeleteAccountModel>> getDeleteAccount(DeleteAccountRequest deleteAccountRequest);
}
