import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/features/search/data/response/Searched_item_list_response.dart';

abstract class SearchLocalDataSources {
  Future<Unit> cacheLocalSearchHistory({required String query});
  Future<AllSearchItemsResponse> getCachedSearchHistory({required String query});
}
class SearchLocalDataSourcesImp implements SearchLocalDataSources{

  @override
  Future<AllSearchItemsResponse> getCachedSearchHistory({required String query}) {
    // TODO: implement getCachedSearchHistory
    throw UnimplementedError();
  }

  @override
  Future<Unit> cacheLocalSearchHistory({required String query}) {
    // TODO: implement cacheLocalSearchHistory
    throw UnimplementedError();
  }
}
