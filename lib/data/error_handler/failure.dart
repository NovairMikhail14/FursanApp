import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// 🔹 Centralized Response Codes & Messages
class ResponseCode {
  static const int SUCCESS = 200;
  static const int NO_CONTENT = 201;
  static const int BAD_REQUEST = 400;
  static const int UNAUTHORIZED = 401;
  static const int FORBIDDEN = 403;
  static const int NOT_FOUND = 404;
  static const int INTERNAL_SERVER_ERROR = 500;

  static const int CONNECT_TIMEOUT = -1;
  static const int CANCEL = -2;
  static const int RECEIVE_TIMEOUT = -3;
  static const int SEND_TIMEOUT = -4;
  static const int NO_INTERNET = -5;
  static const int UNKNOWN = -6;
}

class ResponseMessage {
  static const String SERVER_ERROR = "Server error, try again later";
  static const String NETWORK_ERROR = "Network error, please check connection";
  static const String UNAUTHORIZED = "Unauthorized, please login again";
  static const String TIMEOUT = "Request timeout, try again";
  static const String CANCEL = "Request cancelled";
  static const String UNKNOWN = "Unexpected error occurred";
  static const String CACHE_ERROR = "Cache error";
}

class ServerFailure extends Failure {
  final List<String>? errors;

  const ServerFailure({required String message, this.errors}) : super(message);

  @override
  List<Object?> get props => [message, errors];
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({String message = ResponseMessage.UNAUTHORIZED})
      : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure({String message = ResponseMessage.CACHE_ERROR})
      : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure({String message = ResponseMessage.NETWORK_ERROR})
      : super(message);
}

class UnknownFailure extends Failure {
  const UnknownFailure({String message = ResponseMessage.UNKNOWN})
      : super(message);
}

/// 🔹 Error Handler
class ErrorHandler {
  static Failure handle(dynamic error) {
    if (error is DioException) {
      return _mapDioError(error);
    } else {
      return const UnknownFailure();
    }
  }

  static Failure _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure();

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final message =
            error.response?.statusMessage ?? ResponseMessage.SERVER_ERROR;

        if (statusCode == ResponseCode.UNAUTHORIZED) {
          return const UnauthorizedFailure();
        }

        return ServerFailure(
          message: message,
          errors: (error.response?.data is Map<String, dynamic>)
              ? (error.response?.data['errors'] as List<dynamic>?)
                  ?.map((e) => e.toString())
                  .toList()
              : null,
        );

      case DioExceptionType.cancel:
        return const NetworkFailure();

      case DioExceptionType.connectionError:
        return const NetworkFailure();

      case DioExceptionType.unknown:
      default:
        return const UnknownFailure();
    }
  }
}
