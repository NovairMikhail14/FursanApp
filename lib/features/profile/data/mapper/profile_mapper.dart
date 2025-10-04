import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/profile/data/response/profile_data_model.dart';
import 'package:fursan_travel_app/features/profile/domain/models/profile_data_model.dart';

extension ProfileDataResponseMapper on ProfileDataResponse {
  ProfileDataModel toDomain() {
    return ProfileDataModel(
      this.id.orZeroNum(),
      this.firstName.orEmpty(),
      this.lastName.orEmpty(),
      this.email.orEmpty(),
      this.status.orEmpty(),
      this.featuredImageId, 
      this.role.orEmpty(),
      this.deletedAt, 
      this.createdAt.orEmpty(),
      this.updatedAt.orEmpty(),
    );
  }}

extension DeleteAccountResponseMapper  on DeleteAccountResponse{
  DeleteAccountModel toDomain(){
    return DeleteAccountModel(this.delete.orEmpty());
  }
}
