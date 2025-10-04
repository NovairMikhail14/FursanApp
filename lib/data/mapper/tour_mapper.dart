// import 'package:fursan_travel_app/app/extensions.dart';
// import 'package:fursan_travel_app/data/responses/tour/tour_responses.dart';
// import 'package:fursan_travel_app/domain/models/tour/tour_model.dart';
//
//
// extension ProgramResponseMapper on ProgramResponse?{
//   Program toDomain(){
//     return Program(
//         this?.id.orZero()??0,
//         this?.name_en.orEmpty()??"",
//         this?.name_ar.orEmpty()??"",
//         this?.desc_en.orEmpty()??"",
//         this?.desc_ar.orEmpty()??"");
//   }
// }
// extension ProgramResponseListMapper on List<ProgramResponse>? {
//   List<Program> toDomain() {
//     return this?.map((e) => e.toDomain()).toList() ?? [];
//   }
// }
// extension TourResponseeMapper on TourResponse? {
//   Tour toDomain() {
//     return Tour(
//         this?.id.orZero()??0,
//         this?.slug.orEmpty()??"",
//         this?.name_en.orEmpty()??"",
//         this?.name_ar.orEmpty()??"",
//         this?.slogan_en.orEmpty()??"",
//         this?.slogan_ar.orEmpty()??"",
//         this?.image.orEmpty()??"",
//         this?.offer_title_en.orEmpty()??"",
//         this?.offer_title_ar.orEmpty()??"",
//         this?.duration.orEmpty()??"",
//         this?.info_en.orEmpty()??"",
//         this?.info_ar.orEmpty()??"",
//         this?.include_en.orEmpty()??"",
//         this?.include_ar.orEmpty()??"",
//         this?.exclude_en.orEmpty()??"",
//         this?.exclude_ar.orEmpty()??"",
//         this?.notes_en.orEmpty()??"",
//         this?.notes_ar.orEmpty()??"",
//         this?.single_price.orEmpty()??"",
//         this?.double_price.orEmpty()??"",
//         this?.triple_price.orEmpty()??"",
//         this?.status.orEmpty()??"",
//         this?.order.orEmpty()??"",
//         this?.programsResponse?.toDomain()??[]
//     );
// }
// }
