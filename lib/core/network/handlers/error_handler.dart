/// Error Handler
/// Handles network errors and converts them to user-friendly failure objects

part of '../export.dart';

class ErrorHandler implements Exception {
  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      failure = _handleError(error);
    } else {
      failure = NetworkResponse.DEFAULT.getMessage();
    }
  }

  //! Data Member
  Failure? failure;
}

//! Handle this (Dio) Apis Exception
Failure _handleError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return NetworkResponse.CONNECT_TIMEOUT.getMessage();
    case DioExceptionType.sendTimeout:
      return NetworkResponse.SEND_TIMEOUT.getMessage();
    case DioExceptionType.receiveTimeout:
      return NetworkResponse.RECEIVE_TIMEOUT.getMessage();
    case DioExceptionType.connectionError:
      return NetworkResponse.NO_INTERNET_CONNECTION.getMessage();
    case DioExceptionType.badCertificate:
      return NetworkResponse.DEFAULT.getMessage();
    case DioExceptionType.badResponse:
      if (error.response != null &&
          error.response?.statusCode != null &&
          error.response?.statusMessage != null) {
        // Check for token expiry (401 Unauthorized)
        if (error.response?.statusCode == 401) {
          return Failure(
            code: 401,
            message: 'Session expired. Please login again.',
          );
        }

        return Failure(
          code: error.response?.statusCode ?? 0,
          message: '${error.response?.data["message"] ?? ''}',
        );
      } else {
        return NetworkResponse.DEFAULT.getMessage();
      }
    case DioExceptionType.cancel:
      return NetworkResponse.CANCEL.getMessage();
    case DioExceptionType.unknown:
      // Map common offline/lookup failures to NO_INTERNET
      final msg = (error.error?.toString() ?? '').toLowerCase();
      if (msg.contains('socketexception') ||
          msg.contains('failed host lookup')) {
        return NetworkResponse.NO_INTERNET_CONNECTION.getMessage();
      }
      return NetworkResponse.DEFAULT.getMessage();
  }
}
