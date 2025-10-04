
import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/hotels/Data/response/hotel_response.dart';

abstract class HotelRemoteDataSource {
  Future<AllHotelResponse> getAllHotels(GalleryRequest galleryRequest);
}

class HotelRemoteDataSourceImp implements HotelRemoteDataSource {
  AppServiceClient _appServiceClient;

  HotelRemoteDataSourceImp(this._appServiceClient);

  @override
  Future<AllHotelResponse> getAllHotels(GalleryRequest galleryRequest) async {
return await _appServiceClient.getAllHotels();
  }
}
