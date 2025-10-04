import 'package:dartz/dartz.dart';
import 'package:fursan_travel_app/data/error_handler/failure.dart';

abstract class BaseUseCase<Input,Output>{
  Future<Either<Failure,Output>> call(Input input);
}