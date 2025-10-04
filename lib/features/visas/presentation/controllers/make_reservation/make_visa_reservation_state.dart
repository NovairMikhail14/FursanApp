part of 'make_visa_reservation_cubit.dart';

@immutable
sealed class MakeVisaReservationState {}

final class MakeVisaReservationInit extends MakeVisaReservationState {}

final class MakeVisaReservationLoading extends MakeVisaReservationState {}

final class MakeVisaReservationSuccess extends MakeVisaReservationState {
  final dynamic visaReservationModel;
  MakeVisaReservationSuccess(this.visaReservationModel);
}

final class MakeVisaReservationFailure extends MakeVisaReservationState {}


class MakeVisaReservationFilesUpdated extends MakeVisaReservationState {
  final List<PlatformFile> files;
  MakeVisaReservationFilesUpdated(this.files);
}