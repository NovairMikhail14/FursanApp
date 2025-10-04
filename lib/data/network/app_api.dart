import 'package:dio/dio.dart';
import 'package:fursan_travel_app/features/authentication/data/response/authentication_response.dart';
import 'package:fursan_travel_app/features/contact_us/data/response/contact_us_response.dart';
import 'package:fursan_travel_app/features/home/data/response/gallery_response.dart';
import 'package:fursan_travel_app/features/hotels/Data/response/hotel_response.dart';
import 'package:fursan_travel_app/features/notifications/data/response/notification_response.dart';
import 'package:fursan_travel_app/features/profile/data/response/profile_data_model.dart';
import 'package:fursan_travel_app/features/search/data/response/Searched_item_list_response.dart';
import 'package:fursan_travel_app/features/tours/data/response/all_tours_response.dart';
import 'package:fursan_travel_app/features/tours/data/response/tour_details_response.dart';
import 'package:fursan_travel_app/features/visas/data/response/all_visas_response.dart';
import 'package:fursan_travel_app/features/visas/data/response/visa_details_response.dart';
import 'package:retrofit/http.dart';
import 'api_constants.dart';

part 'app_api.g.dart';

@RestApi(baseUrl: APIConstant.baseUrl)
abstract class AppServiceClient {
  factory AppServiceClient(Dio dio, {String baseUrl}) = _AppServiceClient;
  //
  // @GET(APIConstant.allVisas)
  // Future<List<VisaResponse>> getAllVisas();
  //
  // @GET("${APIConstant.visaDetails}{slug}")
  // Future<VisaResponse> getVisaDetails(@Path("slug") String slug);
  //
  // // @GET(APIConstant.allTours)
  // // Future<List<TourResponse>> getAllTours();
  //
  // // @GET("${APIConstant.toursDetails}{slug}")
  // // Future<TourResponse> getToursDetails(@Path("slug") String slug);
  //
  // // 
  // // Future<AuthenticationResponse> login(
  // //   @Field('email') String email,
  // //   @Field('password') String password,
  // // );

  @GET("")
  Future<ContactUsResponse> sendContactUsForm(
   @Field('sender_name') String senderName,
   @Field('sender_email_address') String senderEmailAddress,
   @Field('sender_phone_number') String senderPhoneNumber,
   @Field('sender_address') String senderAddress,
   @Field('message') String message,
  );
  @GET("")
  Future<AllHotelResponse> getAllHotels();
  @GET("")
  Future<ProfileDataResponse> getProfileData();
  @GET("")
  Future<DeleteAccountResponse> deleteAccount();




//-Search--------------------------
  @GET("${APIConstant.search}{slug}")
Future<AllSearchItemsResponse> getSearchItemList(
  @Path("name_en") String NameCountryEN
);

//-Notification----------------------
  @GET(APIConstant.notification)
  Future<NotificationListResponse> getNotificationListData();
  // Future<NotificationResponse> getNotificationData();

//-Authintication--------------------
  @POST(APIConstant.login)
  Future<UserLoginResponse> login(
    @Field('email') String email,
    @Field('password') String password,
  );
  @POST(APIConstant.signIn)
  Future<UserSignUpResponse> singUp(
    @Field('first_name') String firstName,
    @Field('last_name') String lastName,
    @Field('email') String email,
    @Field('password') String password,
  );
  @POST(APIConstant.logOut)
  Future<LogOutResponse> logOut();

//-Gallery--------------------
  @GET(APIConstant.gallery)
  Future<GalleryResponse> getGalleryData();

//-Tours--------------------
  @GET(APIConstant.allTours)
  Future<List<TourResponse>> getAllTours();
 
  @GET("${APIConstant.toursDetails}{slug}")
  Future<TourDetailsResponse> getTourDetails(@Path("slug") String slug);
 
   @POST("${APIConstant.tourReservation}")
  Future<ReservationTourResponse> makeReservationTour(
  @Field('tour_id') int tourId,
  @Field('name') String name,
  @Field('email') String email,
  @Field('phone') String phone,
  @Field('date') String date,
  @Field('adult') String adult,
  @Field('child') String child,
  @Field('adults') String adults,
  );


//-Visa--------------------
  @GET(APIConstant.allVisas)
  Future<List<VisaDetailsResponse>> getAllVisas();

  @GET("${APIConstant.visaDetails}{slug}")
  Future<VisaDetailsResponse> getVisaDetails(@Path("slug") String slug);

  @POST("${APIConstant.visaReservation}")
  Future makeVisaReservation(
  @Field('visa_id') String visaId,
  @Field('first_name') String firstName,
  @Field('last_name') String lastName,
  @Field('people_count') String peopleCount,
  @Field('phone') String phone,
  );
}

