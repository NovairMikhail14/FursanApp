import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/home/domain/models/gallary_model.dart';

abstract class HomeRepository {
  Future<Either<Failure, GalleryModel>> getGalleryData(GalleryRequest galleryRequest);
}
