import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/app/base_usecase.dart';
import '../models/authentication_model.dart';
import '../repositories/repository.dart';
class LoginInput{
  String email;
  String password;
  LoginInput(this.email, this.password);
}
class SingUpInput{
   String firstName;
  String lastName;
  String email;
  String password;
  SingUpInput(this.firstName,this.lastName,this.email, this.password);
}
class LogOutInput{
  LogOutInput();
}

class LogOutUseCase implements BaseUseCase<LogOutInput,LogOutModel>{
  final AuthenticationRepository _repository;
  LogOutUseCase(this._repository);
  @override
  Future<Either<Failure, LogOutModel>> call(LogOutInput input) async{
   return await _repository.logOut();
  }
}

class LoginUseCase implements BaseUseCase<LoginInput,UserLoginModel> {
  final AuthenticationRepository _repository;
  const LoginUseCase(this._repository);
  
  @override
  Future<Either<Failure, UserLoginModel>> call(LoginInput input) async{
    return await _repository.logIn(LoginRequest(input.email, input.password));
  }
  
}
class SignUpUseCase implements BaseUseCase<SingUpInput,UserSignUpModel> {
  final AuthenticationRepository _repository;
  const SignUpUseCase(this._repository);
  
  @override
  Future<Either<Failure, UserSignUpModel>> call(SingUpInput input) async{
    return await _repository.SignUp(SingUpRequest(input.firstName, input.lastName, input.email, input.password) );
  }

}
