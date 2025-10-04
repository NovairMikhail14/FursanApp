import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart';
import 'package:fursan_travel_app/features/hotels/Domain/use_cases/get_all_hotels_use_case.dart';
part 'all_hotels_state.dart';

class AllHotelsCubit extends Cubit<AllHotelsState> {
  final GetAllHotelsUseCase _getAllHotelsUseCase;
  AllHotelsCubit(this._getAllHotelsUseCase) : super(AllHotelsLoading()){
    getAllHotels();
  }

  Future getAllHotels() async {
    final result = await _getAllHotelsUseCase.call(AllHotelsInput());
    return result.fold((f) => emit(AllHotelsFailure()),
        (allHotelsModel) => emit(AllHotelsSuccess(allHotelsModel: allHotelsModel)));
  }
}
