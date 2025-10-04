import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/search/domain/model/Searched_item_list_model.dart';


abstract class SearchRepository {
  Future<Either<Failure, AllSearchItemsModel>> searchForItem(
     GetSearchItemListRequest  getSearchItemListRequest);
}
