import 'package:fursan_travel_app/app/extensions.dart';
import 'package:fursan_travel_app/features/search/data/response/Images-response.dart';
import 'package:fursan_travel_app/features/search/data/response/Searched_item_list_response.dart';
import 'package:fursan_travel_app/features/search/domain/model/Images.dart';
import 'package:fursan_travel_app/features/search/domain/model/Searched_item_list_model.dart';

extension ImagesTourResponseMapper on ImagesTourResponse {
  ImagesModel toDomain() {
    return ImagesModel(
      this.id.orZeroNum(),
      this.albumId, // keep dynamic
      this.originalFilename.orEmpty(),
      this.imageFilename.orEmpty(),
      this.thumbFilename.orEmpty(),
      this.captionEn.orEmpty(),
      this.captionAr.orEmpty(),
      this.createdAt.orEmpty(),
      this.updatedAt.orEmpty(),
      this.pivot?.toDomain() ??
          PivotImageModel(0, 0, "", ""), // fallback if null
    );
  }
}

extension PivotImageTourResponseMapper on PivotImageTourResponse {
  PivotImageModel toDomain() {
    return PivotImageModel(
      this.productId.orZeroNum(),
      this.imageId.orZeroNum(),
      this.createdAt.orEmpty(),
      this.updatedAt.orEmpty(),
    );
  }
}
extension SearchedItemListResponseMapper on SearchedItemListResponse {
  SearchedItemListModel toDomain() {
    return SearchedItemListModel(
      this.id.orZeroNum(),
      this.categoryId.orZeroNum(),
      this.slug.orEmpty(),
      this.nameEn.orEmpty(),
      this.nameAr.orEmpty(),
      this.offerTitleEn, // still dynamic
      this.offerTitleAr, // still dynamic
      this.durationEn.orEmpty(),
      this.durationAr.orEmpty(),
      this.infoAr.orEmpty(),
      this.programAr.orEmpty(),
      this.includeAr.orEmpty(),
      this.excludeAr.orEmpty(),
      this.notesAr.orEmpty(),
      this.status.orEmpty(),
      this.order.orZeroNum(),
      this.infoEn.orEmpty(),
      this.programEn.orEmpty(),
      this.includeEn.orEmpty(),
      this.excludeEn.orEmpty(),
      this.notesEn.orEmpty(),
      this.tktSinglePrice.orZeroNum(),
      this.tktTriblePrice.orZeroNum(),
      this.tktChd2Price.orZeroNum(),
      this.tktChd6Price.orZeroNum(),
      this.tktEnfPrice.orZeroNum(),
      this.transSinglePrice.orZeroNum(),
      this.transTriblePrice.orZeroNum(),
      this.transChd2Price.orZeroNum(),
      this.transChd6Price.orZeroNum(),
      this.transEnfPrice.orZeroNum(),
      this.hotelSinglePrice.orZeroNum(),
      this.hotelTriblePrice.orZeroNum(),
      this.hotelChd2Price.orZeroNum(),
      this.hotelChd6Price.orZeroNum(),
      this.hotelEnfPrice.orZeroNum(),
      this.visaSinglePrice.orZeroNum(),
      this.visaTriblePrice.orZeroNum(),
      this.visaChd2Price.orZeroNum(),
      this.visaChd6Price.orZeroNum(),
      this.visaEnfPrice.orZeroNum(),
      this.seatsAvailable.orZeroNum(),
      this.file.orEmpty(),
      this.commition.orEmpty(),
      this.startDate.orEmpty(),
      this.endDate.orEmpty(),
      this.createdAt.orEmpty(),
      this.updatedAt.orEmpty(),
      this.category,
      this.images?.map((e) => e.toDomain()).toList() ?? [],
    );
  }
}
