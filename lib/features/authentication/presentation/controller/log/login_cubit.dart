import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/authentication/domain/models/authentication_model.dart';
import 'package:fursan_travel_app/features/authentication/domain/use_cases/authentication_use_case.dart';
import 'package:fursan_travel_app/utils/local_storage/cach_keys.dart';
import 'package:fursan_travel_app/utils/local_storage/cache_helper.dart';
import 'package:meta/meta.dart';

import '../../../../../generated/l10n.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final LoginUseCase _loginUseCase;
  final LogOutUseCase _logOutUseCase;
  bool isGuest = true;

  LoginCubit(this._loginUseCase, this._logOutUseCase) : super(LoginInit());

  /// login and change user state , register token and user state
  Future login() async {
    emit(LoginLoading());
    final result = await _loginUseCase.call(
        LoginInput(emailController.text.trim().toString(), passwordController.text.trim().toString()));
    return result.fold((l) => emit(LoginFailure()), (model) {
      if (model.token != null) {
        isGuest = false;
        PrefService.putString(key: CacheKeys.token, value: model.token!);
        PrefService.putBoolean(key: CacheKeys.isGuest, value: isGuest);
        isGuest = PrefService.getBoolean(defaultValue: true, key: CacheKeys.isGuest);

        emit(LoginSuccess(model));
      } else {
        isGuest = true;
        PrefService.putBoolean(key: CacheKeys.isGuest, value: isGuest);
        emit(LoginSuccess(model));
      }
    });
  }

  /// log out and change user state
  Future logOut() async {
    final result = await _logOutUseCase.call(LogOutInput());
    return result.fold((f) => emit(LogOutFailure()), (model) {
      isGuest = true;
      PrefService.putString(key: CacheKeys.token, value: "");
      PrefService.putBoolean(key: CacheKeys.isGuest, value: isGuest);
      emit(LogOutSuccess(model));
    });
  }

  /// check the user state
  Future checkIsGuestOrUser() async {
    isGuest = await PrefService.getBoolean(defaultValue: true, key: CacheKeys.isGuest);
  }
}
