import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/tours/data/response/all_tours_response.dart';
import 'package:fursan_travel_app/features/tours/data/response/tour_details_response.dart';

abstract class ToursRemoteDataSources {
  Future<List<TourResponse>> getAllTours(GetAllToursRequest getAllToursRequest);
  Future<TourDetailsResponse> getTourDetails(GetToursDetailsRequest getToursDetailsRequest);
  Future<ReservationTourResponse> makeReservationTour(PostToursReservationsRequest postToursReservationsRequest);
}

class ToursRemoteDataSourcesImp implements ToursRemoteDataSources {
  AppServiceClient _appServiceClient;
  ToursRemoteDataSourcesImp(this._appServiceClient);

  @override
  Future<List<TourResponse>> getAllTours(GetAllToursRequest getAllToursRequest)async {

return await _appServiceClient.getAllTours();
  }

  @override
  Future<TourDetailsResponse> getTourDetails(GetToursDetailsRequest getToursDetailsRequest)async {
return await _appServiceClient.getTourDetails(getToursDetailsRequest.slug);
  }

  @override
  Future<ReservationTourResponse> makeReservationTour(PostToursReservationsRequest postToursReservationsRequest)async {
 return await _appServiceClient.makeReservationTour(
  postToursReservationsRequest.tourId,
  postToursReservationsRequest.name,
  postToursReservationsRequest.email,
  postToursReservationsRequest.phone,
  postToursReservationsRequest.date,
  postToursReservationsRequest.adult,
  postToursReservationsRequest.child,
  postToursReservationsRequest.adults,
 );
  }

}
