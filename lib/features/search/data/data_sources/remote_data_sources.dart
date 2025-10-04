import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/search/data/response/Searched_item_list_response.dart';

abstract class SearchRemoteDataSources {
  Future<AllSearchItemsResponse> getSearchItemList(GetSearchItemListRequest getSearchItemListRequest);
}

class SearchRemoteDataSourcesImp implements SearchRemoteDataSources {
  final AppServiceClient _appServiceClient;
  const SearchRemoteDataSourcesImp(this._appServiceClient);
  @override
  Future<AllSearchItemsResponse> getSearchItemList(GetSearchItemListRequest getSearchItemListRequest) async {
   return await _appServiceClient.getSearchItemList(getSearchItemListRequest.NameCountryEN);
  }
}
