class HotelModel {
  final int hotelId;
  final int hotelStar;
  final String hotelName;
  final int adultSingle;
  final int adultDouble;
  final int adultTriple;



  HotelModel(
     this.hotelId,
     this.hotelName,
     this.adultSingle,
     this.adultDouble,
     this.adultTriple,
     this.hotelStar,
  );
}
class AllHotelsModel{
List<HotelModel> listHotelModel;
AllHotelsModel(this.listHotelModel);
}
