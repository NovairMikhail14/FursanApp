import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/search/domain/model/Searched_item_list_model.dart';
import 'package:fursan_travel_app/features/search/domain/repositories/repository.dart';

class GetSearchItemLisInput{
    String NameCountryEN;
    GetSearchItemLisInput(this.NameCountryEN);
}

class SearchForItemUseCase implements BaseUseCase<GetSearchItemLisInput,AllSearchItemsModel> {
  final SearchRepository _repository;
  const SearchForItemUseCase(this._repository);

  Future<Either<Failure, AllSearchItemsModel>> call(GetSearchItemLisInput input) async {
    return  await _repository.searchForItem(GetSearchItemListRequest(input.NameCountryEN));
  }
}
