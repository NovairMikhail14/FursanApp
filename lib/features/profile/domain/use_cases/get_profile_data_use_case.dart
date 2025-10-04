import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/profile/domain/models/profile_data_model.dart';
import 'package:fursan_travel_app/features/profile/domain/repository/repository.dart';
class ProfileDataInput{}
class DeleteAccountInput{}
class GetProfileDataUseCase implements BaseUseCase<ProfileDataInput,ProfileDataModel>{
  final ProfileRepository _repository;
  const GetProfileDataUseCase(this._repository);
  Future<Either<Failure, ProfileDataModel >> call(ProfileDataInput profileDataInput) async{
    return await _repository.getProfileData(ProfileDataRequest() );
  }
}
class DeleteAccountUseCase implements BaseUseCase<DeleteAccountInput,DeleteAccountModel>{
  final ProfileRepository _repository;
  const DeleteAccountUseCase(this._repository);
  Future<Either<Failure, DeleteAccountModel >> call(DeleteAccountInput deleteAccountInput) async {
    return await _repository.getDeleteAccount(DeleteAccountRequest() );
  }
}
