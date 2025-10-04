import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/visas/data/response/all_visas_response.dart';
import 'package:fursan_travel_app/features/visas/data/response/visa_details_response.dart';
import 'package:fursan_travel_app/features/visas/domain/model/all_visas_model.dart';
import 'package:fursan_travel_app/features/visas/domain/model/visa_details_model.dart';

extension VisaResponseMapper on VisaResponse {
  VisaModel toDomain() {
    return VisaModel(
      this.id.orZeroNum(),
      this.slug.orEmpty(),
      this.titleEn.orEmpty(),
      this.titleAr.orEmpty(),
      this.imageName.orEmpty(),
    );
  }
}

extension AllVisasResponseMapper on AllVisasResponse {
  AllVisasModel toDomain() {
    return AllVisasModel(
      this.visas?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}

extension VisaDetailsResponseMapper on VisaDetailsResponse {
  VisaDetailsModel toDomain() {
    return VisaDetailsModel(
      this.id.orEmpty(),
      this.slug.orEmpty(),
      this.titleEn.orEmpty(),
      this.titleAr.orEmpty(),
      this.typeEn.orEmpty(),
      this.typeAr.orEmpty(),
      this.workDurationEn.orEmpty(),
      this.workDurationAr.orEmpty(),
      this.stayDurationEn.orEmpty(),
      this.stayDurationAr.orEmpty(),
      this.validDurationEn.orEmpty(),
      this.validDurationAr.orEmpty(),
      this.price.orEmpty(),
      this.rquirementsAr.orEmpty(),
      this.rquirementsEn.orEmpty(),
      this.notesAr.orEmpty(),
      this.notesEn.orEmpty(),
      this.imageName.orEmpty(),
      this.status_en.orEmpty(),
      this.status_ar.orEmpty()
    );
  }
}
extension MakeVisaReservationResponseMapper on MakeVisaReservationResponse{
  MakeVisaReservationModel toDomain(){
   return MakeVisaReservationModel();
  }
}