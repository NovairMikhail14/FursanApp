// import 'package:dio/dio.dart';
// import 'package:equatable/equatable.dart';
// class Failure extends Equatable {
//   final int? code;
//   final String message;
//   final dynamic details;
//
//   const Failure({
//     this.code,
//     required this.message,
//     this.details,
//   });
//
//   @override
//   List<Object?> get props => [code, message, details];
// }
// enum DataSource {
//   SUCCESS,
//   NO_CONTENT,
//   BAD_REQUEST,
//   FORBIDDEN,
//   UNAUTHORISED,
//   NOT_FOUND,
//   REQUEST_TIMEOUT,
//   INTERNAL_SERVER_ERROR,
//   CONNECT_TIMEOUT,
//   CANCEL,
//   RECEIVE_TIMEOUT,
//   SEND_TIMEOUT,
//   CACHE_ERROR,
//   NO_INTERNET_CONNECTION,
//   DEFAULT
// }
//
// class ResponseCode {
//   static const int SUCCESS = 200;
//   static const int NO_CONTENT = 201;
//   static const int BAD_REQUEST = 400;
//   static const int UNAUTHORISED = 401;
//   static const int FORBIDDEN = 403;
//   static const int NOT_FOUND = 404;
//   static const int REQUEST_TIMEOUT = 408;
//   static const int INTERNAL_SERVER_ERROR = 500;
//   static const int CONNECT_TIMEOUT = 0;
//   static const int CANCEL = -2;
//   static const int RECEIVE_TIMEOUT = -3;
//   static const int SEND_TIMEOUT = -4;
//   static const int CACHE_ERROR = -5;
//   static const int NO_INTERNET_CONNECTION = -6;
//   static const int DEFAULT = -7;
// }
//
// class ResponseMessage {
//   static const String SUCCESS = "OK";
//   static const String NO_CONTENT = "Success";
//   static const String BAD_REQUEST = "Bad request, try again later";
//   static const String UNAUTHORISED = "User is unauthorised, try again later";
//   static const String FORBIDDEN = "Forbidden request, try again later";
//   static const String NOT_FOUND = "Resource not found";
//   static const String REQUEST_TIMEOUT = "Request timeout";
//   static const String INTERNAL_SERVER_ERROR = "Server error";
//   static const String CONNECT_TIMEOUT = "Connection timeout";
//   static const String CANCEL = "Request was cancelled";
//   static const String RECEIVE_TIMEOUT = "Receive timeout";
//   static const String SEND_TIMEOUT = "Send timeout";
//   static const String CACHE_ERROR = "Cache error";
//   static const String NO_INTERNET_CONNECTION = "No internet connection";
//   static const String DEFAULT = "Unexpected error";
// }
//
// extension DataSourceExtension on DataSource {
//   Failure getFailure() {
//     switch (this) {
//       case DataSource.SUCCESS:
//         return Failure(
//             code: ResponseCode.SUCCESS, message: ResponseMessage.SUCCESS);
//       case DataSource.NO_CONTENT:
//         return Failure(
//             code: ResponseCode.NO_CONTENT, message: ResponseMessage.NO_CONTENT);
//       case DataSource.BAD_REQUEST:
//         return Failure(
//             code: ResponseCode.BAD_REQUEST,
//             message: ResponseMessage.BAD_REQUEST);
//       case DataSource.FORBIDDEN:
//         return Failure(
//             code: ResponseCode.FORBIDDEN, message: ResponseMessage.FORBIDDEN);
//       case DataSource.UNAUTHORISED:
//         return Failure(
//             code: ResponseCode.UNAUTHORISED,
//             message: ResponseMessage.UNAUTHORISED);
//       case DataSource.NOT_FOUND:
//         return Failure(
//             code: ResponseCode.NOT_FOUND, message: ResponseMessage.NOT_FOUND);
//       case DataSource.REQUEST_TIMEOUT:
//         return Failure(
//             code: ResponseCode.REQUEST_TIMEOUT,
//             message: ResponseMessage.REQUEST_TIMEOUT);
//       case DataSource.INTERNAL_SERVER_ERROR:
//         return Failure(
//             code: ResponseCode.INTERNAL_SERVER_ERROR,
//             message: ResponseMessage.INTERNAL_SERVER_ERROR);
//       case DataSource.CONNECT_TIMEOUT:
//         return Failure(
//             code: ResponseCode.CONNECT_TIMEOUT,
//             message: ResponseMessage.CONNECT_TIMEOUT);
//       case DataSource.CANCEL:
//         return Failure(
//             code: ResponseCode.CANCEL, message: ResponseMessage.CANCEL);
//       case DataSource.RECEIVE_TIMEOUT:
//         return Failure(
//             code: ResponseCode.RECEIVE_TIMEOUT,
//             message: ResponseMessage.RECEIVE_TIMEOUT);
//       case DataSource.SEND_TIMEOUT:
//         return Failure(
//             code: ResponseCode.SEND_TIMEOUT,
//             message: ResponseMessage.SEND_TIMEOUT);
//       case DataSource.CACHE_ERROR:
//         return Failure(
//             code: ResponseCode.CACHE_ERROR,
//             message: ResponseMessage.CACHE_ERROR);
//       case DataSource.NO_INTERNET_CONNECTION:
//         return Failure(
//             code: ResponseCode.NO_INTERNET_CONNECTION,
//             message: ResponseMessage.NO_INTERNET_CONNECTION);
//       case DataSource.DEFAULT:
//         return Failure(
//             code: ResponseCode.DEFAULT, message: ResponseMessage.DEFAULT);
//     }
//   }
// }
// class ErrorHandler {
//   late Failure failure;
//   ErrorHandler.handle(dynamic error) {
//     if (error is DioException) {
//       failure = _handleError(error);
//     } else {
//       failure = DataSource.DEFAULT.getFailure();
//     }
//   }
//   Failure _handleError(DioException error) {
//     switch (error.type) {
//       case DioExceptionType.connectionTimeout:
//         return DataSource.CONNECT_TIMEOUT.getFailure();
//       case DioExceptionType.sendTimeout:
//         return DataSource.SEND_TIMEOUT.getFailure();
//       case DioExceptionType.receiveTimeout:
//         return DataSource.RECEIVE_TIMEOUT.getFailure();
//       case DioExceptionType.badCertificate:
//         return DataSource.BAD_REQUEST.getFailure();
//       case DioExceptionType.badResponse:
//         if (error.response?.statusCode != null &&
//             error.response?.statusMessage != null) {
//           return Failure(code: error.response?.statusCode! ?? 0,
//               message:error.response?.statusMessage.toString()?? "",details:  error.response?.data?? "");
//         } else {
//           return DataSource.DEFAULT.getFailure();
//         }
//       case DioExceptionType.cancel:
//         return DataSource.CANCEL.getFailure();
//       case DioExceptionType.connectionError:
//         return DataSource.CONNECT_TIMEOUT.getFailure();
//       case DioExceptionType.unknown:
//         return DataSource.DEFAULT.getFailure();
//     }
//   }
// }
