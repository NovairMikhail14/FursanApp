import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/authentication/domain/models/authentication_model.dart';
import 'package:fursan_travel_app/features/authentication/domain/use_cases/authentication_use_case.dart';
import 'package:meta/meta.dart';
part 'sing_up_state.dart';

class SingUpCubit extends Cubit<SingUpState> {
  SignUpUseCase _useCase;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController eMailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  SingUpCubit(this._useCase) : super(SingUpInitial());

  Future<void> signUp(BuildContext context) async {
    emit(SingUpLoading());

    final result = await _useCase.call( 
    SingUpInput(firstNameController.text, lastNameController.text, eMailController.text, passwordController.text));

    result.fold(
          (failure) {
        emit(SingUpFailure(message: failure.message));
      },
          (model) => emit(SingUpSuccess(model)),
    );
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    eMailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
