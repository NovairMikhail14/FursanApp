import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/home/domain/models/gallary_model.dart';
import 'package:fursan_travel_app/features/home/domain/repositories/repository.dart';

class GalleryInput{}
class HomeImagesUseCase  implements BaseUseCase<GalleryInput,GalleryModel>{
  final HomeRepository _repository;
  const HomeImagesUseCase(this._repository);
  
  @override
  Future<Either<Failure, GalleryModel>> call(GalleryInput input) async {
    return await _repository.getGalleryData(GalleryRequest());
  }
}
