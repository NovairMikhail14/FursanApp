import 'package:bloc/bloc.dart';
import 'package:fursan_travel_app/features/home/domain/models/gallary_model.dart';
import 'package:fursan_travel_app/features/home/domain/use_cases/get_gallary_images_use_case.dart';
import 'package:meta/meta.dart';

part 'gallary_state.dart';

class GalleryCubit extends Cubit<GalleryState> {
  final HomeImagesUseCase _homeImagesUseCase;
  GalleryCubit(this._homeImagesUseCase) : super(GalleryInitial()){
    getGalleryData();
  }

  Future getGalleryData() async {
    final result = await _homeImagesUseCase.call(GalleryInput());
    return result.fold((f) => emit(GalleryFailure()),
        (GalleryDataModel) => emit(GallerySuccess(GalleryDataModel)));
  }
}
