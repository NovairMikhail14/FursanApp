import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/hotels/Domain/HotelModel/hotel_model.dart';
import 'package:fursan_travel_app/features/tours/domain/model/reservation_tour_model.dart';
import 'package:fursan_travel_app/features/tours/domain/use_cases/make_reservation_use_case.dart';
import 'package:fursan_travel_app/utils/constants/sizes.dart';
import 'package:meta/meta.dart';



part 'make_tour_reservation_state.dart';

class MakeTourReservationCubit extends Cubit<MakeTourReservationState> {
  final MakeReservationUseCase _makeReservationUseCase;

  MakeTourReservationCubit(this._makeReservationUseCase)
      : super(MakeTourReservationLoading());

  // Form controllers
  final nameController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final eMailController = TextEditingController();
  final countryController = TextEditingController();
  final addressController = TextEditingController();
  final notesController = TextEditingController();
  final filesController = TextEditingController();
  final startDateController = TextEditingController();

  // Adults and children
  int numberOfAdults = 0;
  List<TextEditingController> adultFirstNameControllers = [];
  List<TextEditingController> adultLastNameControllers = [];
  List<TextEditingController> adultAgeControllers = [];

  int numberOfChildren = 0;
  List<TextEditingController> childFirstNameControllers = [];
  List<TextEditingController> childLastNameControllers = [];
  List<TextEditingController> childAgeControllers = [];

  // Hotel selection
  List<HotelModel> availableHotels = [];
  HotelModel? selectedHotel;

  int tourId = 0;

  void setAvailableHotels(List<HotelModel> hotels) {
    availableHotels = hotels;
    emit(MakeTourReservationUpdated());
  }

  void setTour(int tour) {
    tourId = tour;
    emit(MakeTourReservationUpdated());
  }

  void selectHotel(HotelModel? hotel) {
    selectedHotel = hotel;
    emit(MakeTourReservationUpdated());
  }

  void updateNumberOfAdults(int count) {
    numberOfAdults = count;
    adultFirstNameControllers = List.generate(count, (_) => TextEditingController());
    adultLastNameControllers = List.generate(count, (_) => TextEditingController());
    adultAgeControllers = List.generate(count, (_) => TextEditingController());
    emit(MakeTourReservationUpdated());
  }

  void updateNumberOfChildren(int count) {
    numberOfChildren = count;
    childFirstNameControllers = List.generate(count, (_) => TextEditingController());
    childLastNameControllers = List.generate(count, (_) => TextEditingController());
    childAgeControllers = List.generate(count, (_) => TextEditingController());
    emit(MakeTourReservationUpdated());
  }

  Future<void> pickStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            textTheme: TextTheme(
              titleLarge: TextStyle(fontSize: AppSizes.fontSizeMd),
              bodyLarge: TextStyle(fontSize: AppSizes.fontSizeSm),
              labelLarge: TextStyle(fontSize: AppSizes.fontSizeSm),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      startDateController.text = "${picked.toLocal()}".split(' ')[0];
    }
  }

  Future<String?> makeTourReservation(
  int tourId,
  String name,
  String email,
  String phone,
  String date,
  String adult,
  String child,
  String adults,
      ) async {

    final result = await _makeReservationUseCase.call(
        PostToursReservationsInput(tourId, name, email, phone, date, adult, child, adults)
    );

    return result.fold(
          (failure) {
        emit(MakeTourReservationFailure());
        return "Reservation failed, please try again.";
      },
          (reservationModel) {
        emit(MakeTourReservationSuccess(reservationModel));
        return reservationModel.status; // assuming reservationModel is a String message
      },
    );
  }


  @override
  Future<void> close() {
    nameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    eMailController.dispose();
    countryController.dispose();
    addressController.dispose();
    notesController.dispose();
    filesController.dispose();
    startDateController.dispose();
    return super.close();
  }
}
