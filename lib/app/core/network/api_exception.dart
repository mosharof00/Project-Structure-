import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  factory ApiException.fromDio(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return ApiException("Connection timeout");
    }

    if (e.type == DioExceptionType.badResponse) {
      return ApiException(
        e.response?.data['message'] ?? "Server error",
        statusCode: e.response?.statusCode,
      );
    }

    if (e.type == DioExceptionType.unknown) {
      return ApiException("No Internet connection");
    }

    return ApiException("Something went wrong");
  }
}