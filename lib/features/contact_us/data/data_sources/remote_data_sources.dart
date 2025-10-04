import 'package:fursan_travel_app/data/network/app_api.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/contact_us/data/response/contact_us_response.dart';

abstract class ContactUsRemoteDataSources {
  Future<ContactUsResponse> sendContactUsForm( ContactUsRequest contactUsRequest);
}

class ContactUsRemoteDataSourcesImp implements ContactUsRemoteDataSources {
  final AppServiceClient _appServiceClient;
   ContactUsRemoteDataSourcesImp(this._appServiceClient);
  @override
  Future<ContactUsResponse> sendContactUsForm(ContactUsRequest contactUsRequest) async {
    return await _appServiceClient.sendContactUsForm(contactUsRequest.senderName, contactUsRequest.senderEmailAddress, contactUsRequest.senderPhoneNumber, contactUsRequest.senderAddress, contactUsRequest.message);
  }
}
