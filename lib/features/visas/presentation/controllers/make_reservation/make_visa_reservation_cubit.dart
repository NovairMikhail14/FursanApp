import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:fursan_travel_app/common/custom_ui.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/visas/domain/use_cases/make_visa_reservation_use_case.dart';
import 'package:meta/meta.dart';

part 'make_visa_reservation_state.dart';

class MakeVisaReservationCubit extends Cubit<MakeVisaReservationState> {
  final MakeVisaReservationUseCase _makeVisaReservationUseCase;

  // Text controllers
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController eMailController = TextEditingController();
  final TextEditingController visaIdController = TextEditingController();
  final TextEditingController numberOfPassengers = TextEditingController();

  /// Selected files
  List<PlatformFile> selectedFiles = [];

  MakeVisaReservationCubit(this._makeVisaReservationUseCase)
      : super(MakeVisaReservationInit());

  /// Add files
  void addFiles(List<PlatformFile> files) {
    selectedFiles.addAll(files);
    emit(MakeVisaReservationFilesUpdated(selectedFiles));
  }

  /// Remove file
  void removeFile(PlatformFile file) {
    selectedFiles.remove(file);
    emit(MakeVisaReservationFilesUpdated(selectedFiles));
  }

  /// Submit reservation
  Future makeVisaReservation({required String visaID}) async {
    emit(MakeVisaReservationLoading());

    final List<MultipartFile> multipartFiles = [];
    for (var file in selectedFiles) {
      if (file.path != null) {
        multipartFiles.add(
          await MultipartFile.fromFile(
            file.path!,
            filename: file.name,
          ),
        );
      }
    }

    final result = await _makeVisaReservationUseCase.call(
    PostVisaReservationsInput (visaID, firstNameController.text, lastNameController.text, numberOfPassengers.text, phoneController.text));
    //
    // {
    //   "first_name": ,
    //   "last_name": ,
    //   "phone": ,
    //   "email": ,
    //   "people_count": ,
    //   "visa_id": ,
    //   "files[]": multipartFiles,
    // });


    return result.fold(
          (failure) {
        emit(MakeVisaReservationFailure());
        return "Reservation failed, please try again.";
      },
          (reservationModel) {
        emit(MakeVisaReservationSuccess(result));
        return reservationModel; // assuming reservationModel is a String message
      },
    );
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    eMailController.dispose();
    numberOfPassengers.dispose();
    visaIdController.dispose();
    return super.close();
  }
}
