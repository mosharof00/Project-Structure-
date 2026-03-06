import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:quick_cart/app/core/utils/helper_utils.dart';

import '../services/secure_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  // final SecureStorageService storage;

  bool _isRefreshing = false;

  AuthInterceptor(this.dio,
      // this.storage,
      );

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {


    final token = HelperUtils.token;

    if (token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }else{
      debugPrint("Token not found................!");
    }


    handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {

    if (err.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;

      try {
        // If you don’t have refresh token system,
        // just clear and logout
        // await storage.clearAll();

        _isRefreshing = false;

        return handler.reject(err);
      } catch (e) {
        _isRefreshing = false;
        return handler.reject(err);
      }
    }

    handler.next(err);
  }
}