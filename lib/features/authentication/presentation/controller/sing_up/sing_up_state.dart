part of 'sing_up_cubit.dart';

@immutable
sealed class SingUpState {}

final class SingUpInitial extends SingUpState {}

final class SingUpLoading extends SingUpState {}

final class SingUpFailure extends SingUpState {
  final String message;
  SingUpFailure({this.message = "There is something wrong"});
}

final class SingUpSuccess extends SingUpState {
  final UserSignUpModel userSignUpModel;
  SingUpSuccess(this.userSignUpModel);
}
