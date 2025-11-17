import 'package:dio/dio.dart';

abstract class Failure {
  final String errMessage;

  Failure({required this.errMessage});
}

class ServerFailure extends Failure {
  ServerFailure({required super.errMessage});

  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(errMessage: 'Connection timeout with API server');
      case DioExceptionType.sendTimeout:
        return ServerFailure(errMessage: 'Send timeout with API server');
      case DioExceptionType.receiveTimeout:
        return ServerFailure(errMessage: 'Receive timeout with API server');
      case DioExceptionType.badCertificate:
        return ServerFailure(errMessage: 'Invalid certificate from the server');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response!.statusCode!,
          dioException.response!.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure(errMessage: 'Request to API server was cancelled');
      case DioExceptionType.connectionError:
        return ServerFailure(
          errMessage: 'Connection error, please check your internet',
        );
      case DioExceptionType.unknown:
      // ignore: unreachable_switch_default
      default:
        return ServerFailure(
          errMessage: 'Unexpected error: ${dioException.message}',
        );
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(errMessage: response['status_message']);
    } else if (statusCode == 404) {
      return ServerFailure(
        errMessage: 'Your requist not found,Please try later!',
      );
    } else if (statusCode == 500) {
      return ServerFailure(
        errMessage: 'Internal Server error, Please try later!',
      );
    } else {
      return ServerFailure(
        errMessage: 'Oops there was an error, please try again',
      );
    }
  }
}
