import 'package:dio/dio.dart';
import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/visas/data/response/all_visas_response.dart';
import 'package:fursan_travel_app/features/visas/data/response/visa_details_response.dart';
import '../../../../data/network/api_constants.dart';

abstract class VisasRemoteDataSources {
  Future<List<VisaDetailsResponse>> getAllVisas(GetAllVisasRequest getAllVisasRequest );
  Future<VisaDetailsResponse> getVisaDetails( GetVisaRequest getVisaRequest);
  Future<MakeVisaReservationResponse> makeVisaReservation(PostVisaReservationsRequest postVisaReservationsRequest);
}

class VisasRemoteDataSourcesImp  implements VisasRemoteDataSources {
  AppServiceClient _appServiceClient;

  VisasRemoteDataSourcesImp( this._appServiceClient);

  @override
  Future<List<VisaDetailsResponse>> getAllVisas(GetAllVisasRequest getAllVisasRequest )async {
      return await _appServiceClient.getAllVisas();
  }

  @override
  Future<VisaDetailsResponse> getVisaDetails( GetVisaRequest  getVisaRequest)async {
return await _appServiceClient.getVisaDetails(getVisaRequest.slug);  }

  @override
  Future<MakeVisaReservationResponse> makeVisaReservation( PostVisaReservationsRequest postVisaReservationsRequest)async {
      return await _appServiceClient.makeVisaReservation(
  postVisaReservationsRequest.visaId,
  postVisaReservationsRequest.firstName,
  postVisaReservationsRequest.lastName,
  postVisaReservationsRequest.peopleCount,
  postVisaReservationsRequest.phone,
      );
  }

}
