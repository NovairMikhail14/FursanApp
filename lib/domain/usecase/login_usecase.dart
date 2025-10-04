// import 'package:dartz/dartz.dart';
// import 'package:fursan_travel_app/data/error_handler/failure.dart';
// import 'package:fursan_travel_app/data/requstes/requests.dart';
// import 'package:fursan_travel_app/domain/models/authentication/authentication.dart';
// import 'package:fursan_travel_app/domain/repository/repository.dart';
// import 'package:fursan_travel_app/domain/usecase/base_usecase.dart';
//
// class LoginUseCase implements BaseUseCase<LoginInput,Authentication>{
//   final Repository _repository;
//
//   LoginUseCase(this._repository);
//
//   @override
//   Future<Either<Failure, Authentication>> execute(LoginInput input)  async {
//     return await _repository.login(LoginRequest(input.email, input.password));
//   }
// }
// class LoginInput{
//   String email;
//   String password;
//   LoginInput(this.email, this.password);
// }