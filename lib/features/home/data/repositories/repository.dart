import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/home/data/data_sources/local_home_data_spurces.dart';
import 'package:fursan_travel_app/features/home/data/mapper/gallery_mapper.dart';
import 'package:fursan_travel_app/features/home/domain/models/gallary_model.dart';
import '../../domain/repositories/repository.dart';
import '../data_sources/remote_data_sources.dart';

class HomeRepositoryImp implements HomeRepository {
  final NetworkInfo _networkInfo;
  final homeRemoteDataSource _remote;
  final LocalHomeDataSources _local;
  HomeRepositoryImp(this._networkInfo, this._remote,this._local);
  @override
  Future<Either<Failure, GalleryModel>> getGalleryData(GalleryRequest galleryRequest) async{
      if (await _networkInfo.isConnected) {
      try {
        final gallaryModel = await _remote.getGalleryData(galleryRequest);
        await _local.cacheGalleryData(model: gallaryModel);
        return right(gallaryModel.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "================Server Error =============="));
      }
    } else {
      try{
        final gallary= await _local.getGalleryData();
        return right(gallary.toDomain());
      } on CacheFailure{
        return left(CacheFailure());
      }
    }
  }
}
