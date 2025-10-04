import "package:dartz/dartz.dart";
import "package:fursan_travel_app/data/error_handler/failure.dart";
import "package:fursan_travel_app/data/requstes/requests.dart";
import "package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart";

abstract class HotelRepositoryAbs {
  Future<Either<Failure, AllHotelsModel>> getAllHotels(GalleryRequest galleryRequest);

}
