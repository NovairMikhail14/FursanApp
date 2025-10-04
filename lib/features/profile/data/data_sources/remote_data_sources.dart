import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/profile/data/response/profile_data_model.dart';


abstract class ProfileRemoteDataSources {
  Future<ProfileDataResponse>getProfileData(ProfileDataRequest profileDataRequest);
  Future<DeleteAccountResponse> deleteAccount(DeleteAccountRequest deleteAccountRequest);
}

class ProfileRemoteDataSourcesImp implements ProfileRemoteDataSources {
  AppServiceClient _appServiceClient;

   ProfileRemoteDataSourcesImp(this._appServiceClient);

  @override
  Future<ProfileDataResponse> getProfileData(ProfileDataRequest profileDataRequest) async {
    return await _appServiceClient.getProfileData();
  }
  Future<DeleteAccountResponse> deleteAccount(DeleteAccountRequest deleteAccountRequest) async {
    return await _appServiceClient.deleteAccount();
  }

}
