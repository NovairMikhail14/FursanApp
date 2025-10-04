import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import 'package:fursan_travel_app/features/contact_us/domain/models/contact_us_model.dart';
import 'package:fursan_travel_app/features/contact_us/domain/repositories/repository.dart';

class ContactUsInput{
   String senderName;
 String senderEmailAddress;
 String senderPhoneNumber;
 String senderAddress;
 String message;
 ContactUsInput(
  this.senderName,
this.senderEmailAddress,
this.senderPhoneNumber,
this.senderAddress,
this.message
, );
}
class SendContactUsFormUseCase implements BaseUseCase<ContactUsInput,ContactUsModel>{
  final ContactUsRepository _repository;
  const SendContactUsFormUseCase(this._repository);
  
  @override
  Future<Either<Failure, ContactUsModel>> call(ContactUsInput input)async {
    return await _repository.sendContactUsForm(ContactUsRequest(input.senderName, input.senderEmailAddress, input.senderPhoneNumber, input.senderAddress, input.message));
  }

}
