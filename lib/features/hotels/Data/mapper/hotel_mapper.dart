import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/hotels/Data/response/hotel_response.dart';
import 'package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart';

extension HotelResponseMapper on HotelResponse {
  HotelModel toDomain() {
    return HotelModel(
      this.hotelId.orZero(),
      this.hotelName.orEmpty(),
      this.hotelStar.orZero(),
      this.adultSingle.orZero(),
      this.adultDouble.orZero(),
      this.adultTriple.orZero(),
    );
  }
}

extension AllHotelResponseMapper on AllHotelResponse{
  AllHotelsModel toDomain(){
    return AllHotelsModel(this.listHotelResponse?.map((e) => e.toDomain(),).toList()??[]);
  }
}