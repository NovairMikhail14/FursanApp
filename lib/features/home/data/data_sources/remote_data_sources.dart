import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/home/data/response/gallery_response.dart';
import '../../../../data/network/api_constants.dart';

abstract class homeRemoteDataSource {
  Future<GalleryResponse> getGalleryData(GalleryRequest galleryRequest);
}

class homeRemoteDataSourceImp implements homeRemoteDataSource {
  AppServiceClient _appServiceClient;
   homeRemoteDataSourceImp(this._appServiceClient);

  @override
  Future<GalleryResponse> getGalleryData(GalleryRequest galleryRequest) async {
    return _appServiceClient.getGalleryData();
  }
}
