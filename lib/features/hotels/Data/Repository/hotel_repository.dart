import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/hotels/Data/data_source/hotel_local_dataSource.dart';
import 'package:fursan_travel_app/features/hotels/Data/data_source/hotel_remote_dataSource.dart';
import 'package:fursan_travel_app/features/hotels/Data/mapper/hotel_mapper.dart';
import 'package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart';
import 'package:fursan_travel_app/features/hotels/Domain/RepositoryAbs/hotel_repository_abs.dart';
import 'package:fursan_travel_app/features/tours/data/data_sources/local_data_sources.dart';
import 'package:fursan_travel_app/features/tours/data/data_sources/remote_data_sources.dart';


class HotelRepositoryImp extends HotelRepositoryAbs {
  final HotelLocalDatasourceImp local;
  final HotelRemoteDataSourceImp remote;
  final NetworkInfo networkInfo;

  HotelRepositoryImp(
      {required this.local, required this.remote, required this.networkInfo});

  @override
  Future<Either<Failure, AllHotelsModel>> getAllHotels(GalleryRequest galleryRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final AllHotelsModel = await remote.getAllHotels(galleryRequest);
        await local.cacheAllHotels(hotels: AllHotelsModel);
        return Right(AllHotelsModel.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "=============== server failure ================"));
      }
    } else {
      try {
        final allToursModel = await local.getAllHotels();
        return right(allToursModel.toDomain());
      } on CacheFailure {
        return left(CacheFailure());      }
    }
  }

}
