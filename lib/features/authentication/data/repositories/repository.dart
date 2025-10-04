import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/connection/checkNetwork.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';
import 'package:fursan_travel_app/data/requstes/requests.dart';
import 'package:fursan_travel_app/features/authentication/data/data_sources/local_data_sources.dart';
import 'package:fursan_travel_app/features/authentication/data/data_sources/remote_data_sources.dart';
import 'package:fursan_travel_app/features/authentication/data/mapper/authentication_mapper.dart';
import 'package:fursan_travel_app/features/authentication/domain/models/authentication_model.dart';
import '../../domain/repositories/repository.dart';

class AuthenticationRepositoryImp implements AuthenticationRepository {
  final AuthLocalDataSources local;
  final AuthRemoteDataSources remote;
  final NetworkInfo networkInfo;
  AuthenticationRepositoryImp(
      {required this.networkInfo, required this.local, required this.remote});

  @override
  Future<Either<Failure, UserSignUpModel>> SignUp(
     SingUpRequest singUpRequest,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final signUpModel = await remote.singUp(singUpRequest);
        return right(signUpModel.toDomain());
      } on ServerFailure catch (e) {
        return left(ServerFailure(message: e.message));
      } catch (e) {
        return left(ServerFailure(message: ResponseMessage.SERVER_ERROR));
      }
    } else {
      return left(CacheFailure());
    }
  }


  @override
  Future<Either<Failure, UserLoginModel>> logIn(
       LoginRequest loginRequest) async {
    if (await networkInfo.isConnected) {
      try {
        final logInModel = await remote.login(loginRequest);
        return right(logInModel.toDomain());
      } on ServerFailure {
        return left(
            ServerFailure(message: ResponseMessage.SERVER_ERROR));
      }
    } else {
        return left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, LogOutModel>> logOut() async{
  if(await networkInfo.isConnected){
    final logoutModel=await remote.logOut();
    return right(logoutModel.toDomain());
  }else{
    return left(CacheFailure());
  }
  }
}
