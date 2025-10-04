import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/contact_us/data/data_sources/remote_data_sources.dart';
import 'package:fursan_travel_app/features/contact_us/data/mapper/contuctus_mapper.dart';
import 'package:fursan_travel_app/features/contact_us/domain/models/contact_us_model.dart';
import 'package:fursan_travel_app/features/contact_us/domain/repositories/repository.dart';

class ContactUsRepositoryImp implements ContactUsRepository {
  final NetworkInfo NetWorkInfo;
  final ContactUsRemoteDataSources remote;
  const ContactUsRepositoryImp(
      {required this.NetWorkInfo, required this.remote});

  @override
  Future<Either<Failure, ContactUsModel>> sendContactUsForm(ContactUsRequest contactUsRequest) async {
    if (await NetWorkInfo.isConnected) {
      try {
        final ContactUsModel = await remote.sendContactUsForm(contactUsRequest);
        return right(ContactUsModel.toDomain());
      } on ServerFailure {
        return left(ServerFailure(
            message: "============ Server Failure =============="));
      }
    } else {
      return left(CacheFailure());
    }
  }
}
