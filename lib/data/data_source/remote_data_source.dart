// import 'package:fursan_travel_app/data/network/app_api.dart';
// import 'package:fursan_travel_app/data/requstes/requests.dart';
// import 'package:fursan_travel_app/data/responses/login/authentication_responses.dart';
// import 'package:fursan_travel_app/data/responses/tour/tour_responses.dart';
// import 'package:fursan_travel_app/data/responses/visa/visa_responses.dart';
//
// abstract class RemoteDataSource{
//   Future<List<VisaResponse>> getAllVisas(GetAllVisasRequest getAllVisasRequest);
//   Future<VisaResponse> getVisaDetails(GetVisaDetailsRequest getVisaDetailsRequest);
//   Future<List<TourResponse>> getAllTours(GetAllToursRequest getAllToursRequest);
//   Future<TourResponse> getToursDetails(GetToursDetailsRequest getToursDetailsRequest);
//   Future<AuthenticationResponse> login(LoginRequest loginRequest);
// }
// class RemoteDataSourceImpl implements RemoteDataSource{
//   AppServiceClient _appServiceClient;
//   RemoteDataSourceImpl(this._appServiceClient);
//
//   @override
//   Future<List<TourResponse>> getAllTours(GetAllToursRequest getAllToursRequest)async {
//     return await _appServiceClient.getAllTours();
//   }
//
//   @override
//   Future<List<VisaResponse>> getAllVisas(GetAllVisasRequest getAllVisasRequest)async {
//     return await _appServiceClient.getAllVisas();
//   }
//
//   @override
//   Future<TourResponse> getToursDetails(GetToursDetailsRequest getToursDetailsRequest)async {
//     return await _appServiceClient.getToursDetails(getToursDetailsRequest.slug);
//   }
//
//   @override
//   Future<VisaResponse> getVisaDetails(GetVisaDetailsRequest getVisaDetailsRequest)async {
//     return await _appServiceClient.getVisaDetails(getVisaDetailsRequest.slug);
//   }
//
//   // @override
//   // Future<AuthenticationResponse> login(LoginRequest loginRequest)async {
//   //   return await _appServiceClient.login(loginRequest.email, loginRequest.password);
//   // }
//   //
// }