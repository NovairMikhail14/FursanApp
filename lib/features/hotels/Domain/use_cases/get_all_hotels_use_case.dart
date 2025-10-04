import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart';
import 'package:fursan_travel_app/features/hotels/Domain/RepositoryAbs/hotel_repository_abs.dart';
class AllHotelsInput{}
class GetAllHotelsUseCase implements BaseUseCase<AllHotelsInput,AllHotelsModel>{
  final HotelRepositoryAbs repository;
  const GetAllHotelsUseCase(this.repository);
  
  @override
  Future<Either<Failure, AllHotelsModel>> call(AllHotelsInput input) async {
    return await repository.getAllHotels(GalleryRequest());
  }
  // Future<Either<Failure,AllHotelsModel>> call() {
  //   
  // }
}
