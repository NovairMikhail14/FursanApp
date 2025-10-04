import 'package:bloc/bloc.dart';
import 'package:fursan_travel_app/features/search/domain/model/Searched_item_list_model.dart';
import 'package:fursan_travel_app/features/search/domain/use_cases/search_for_item_use_case.dart';
import 'package:meta/meta.dart';
part 'search_state.dart';


class SearchCubit extends Cubit<SearchState> {

  final SearchForItemUseCase _searchForItemUseCase;

  SearchCubit(this._searchForItemUseCase) : super(SearchInitial());
  Future seach(GetSearchItemLisInput getSearchItemLisInput) async {
    emit(SearchLoading());
    final result = await _searchForItemUseCase.call(getSearchItemLisInput);
    return result.fold(
        (f) => emit(SearchFailure()), (model) => emit(SearchSuccess(model)));
  }

}
