import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/authentication/domain/models/authentication_model.dart';

abstract class AuthenticationRepository {
  Future<Either<Failure, UserLoginModel>> logIn(
       LoginRequest loginRequest);
  Future<Either<Failure, LogOutModel>> logOut();
  Future<Either<Failure, UserSignUpModel>> SignUp(
       SingUpRequest singUpRequest);
}
