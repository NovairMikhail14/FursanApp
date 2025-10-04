import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/search/data/data_sources/local_data_sources.dart';
import 'package:fursan_travel_app/features/search/data/data_sources/remote_data_sources.dart';
import 'package:fursan_travel_app/features/search/data/mapper/image_mapper.dart';
import 'package:fursan_travel_app/features/search/domain/model/Searched_item_list_model.dart';
import 'package:fursan_travel_app/features/search/domain/repositories/repository.dart';

class SearchRepositoryImp implements SearchRepository {
  final NetworkInfo _networkInfo;
  final SearchRemoteDataSources _remoteDataSources;
  final SearchLocalDataSources _localDataSources;
  const SearchRepositoryImp(
      this._localDataSources, this._remoteDataSources, this._networkInfo);
  @override
  Future<Either<Failure, AllSearchItemsModel>> searchForItem(GetSearchItemListRequest  getSearchItemListRequest) async {
    if (await _networkInfo.isConnected) {
      try {
        final searchModel =
            await _remoteDataSources.getSearchItemList(getSearchItemListRequest);
        // _localDataSources.cacheLocalSearchHistory(query: query);
        return right(searchModel.items?.map((e) => e.toDomain,).toList() as AllSearchItemsModel);
      } on ServerFailure {
        return left(ServerFailure(message: "===== server failure ========"));
      }
    } else {
      try {
        final searchModel =
            await _localDataSources.getCachedSearchHistory(query: getSearchItemListRequest.NameCountryEN);
        return right(searchModel.items?.map((e) => e.toDomain,).toList() as AllSearchItemsModel);
      } on CacheFailure {
        return left(CacheFailure());
      }
    }
  }
}
