class LoginRequest{
  String email;
  String password;
  LoginRequest(this.email, this.password);
}
class GetVisaRequest{ String slug;
GetVisaRequest(this.slug);}
class GetVisaDetailsRequest{
  String slug;
  GetVisaDetailsRequest(this.slug);
}
class GetAllToursRequest{}
class GetToursDetailsRequest{
  String slug;
  GetToursDetailsRequest(this.slug);
}

class SingUpRequest{
   String firstName;
  String lastName;
  String email;
  String password;
  SingUpRequest(this.firstName,this.lastName,this.email, this.password);
}
class PostToursReservationsRequest{
  int tourId;
  String name;
  String email;
  String phone;
  String date;
  String adult;
  String child;
  String adults;
  PostToursReservationsRequest(this.tourId,this.name,this.email,
  this.phone,this.date,this.adult,this.child,this.adults);
}
class PostVisaReservationsRequest{
  String visaId;
  String firstName;
  String lastName;
  String peopleCount;
  String phone;
  PostVisaReservationsRequest(this.visaId,this.firstName,this.lastName,this.peopleCount,
  this.phone);
}

class GetSearchItemListRequest{
    String NameCountryEN;
    GetSearchItemListRequest(this.NameCountryEN);
}
class ContactUsRequest{
 String senderName;
 String senderEmailAddress;
 String senderPhoneNumber;
 String senderAddress;
 String message;
 ContactUsRequest(
  this.senderName,
this.senderEmailAddress,
this.senderPhoneNumber,
this.senderAddress,
this.message
, );
}

class GalleryRequest{}
class AllHotelRequest{}
class NotificationRequest{}
class NotificationListRequest{}
class ProfileDataRequest{}
class DeleteAccountRequest{}
class GetAllVisasRequest{}