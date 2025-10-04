part of 'gallary_cubit.dart';

@immutable
sealed class GalleryState {}

final class GalleryInitial extends GalleryState {}

final class GalleryLoading extends GalleryState {}

final class GallerySuccess extends GalleryState {
  final GalleryModel galleryModel;
  GallerySuccess(this.galleryModel);
}

final class GalleryFailure extends GalleryState {}
