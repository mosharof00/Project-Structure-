import 'dart:convert';

// import 'package:dio/dio.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:quick_cart/app/core/network/api_endpoints.dart';
import 'package:quick_cart/app/core/network/auth_interceptor.dart';

import '../../data/models/category_model.dart';
import '../services/secure_storage_service.dart';
import 'api_exception.dart';

abstract class IApiService {
  /// Category
  Future<CategoryModel> getCategory();

  /// Product
  // Future<ProductListModel> getProduct({
  //   String? sort,
  //   String? filterType,
  //   String? filterSize,
  //   String? filterColor,
  //   int? categoryId,
  //   int? subCategoryId,
  //   int? collectionId,
  //   int? brandId,
  //   int? storeId,
  //   int? page,
  // });
}

class ApiServices implements IApiService {
  final Dio _dio;

  ApiServices()
    : _dio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoint.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      ) {
    _dio.interceptors.add(AuthInterceptor(_dio));
    // _dio.interceptors.add(
    //   LogInterceptor(
    //     request: true,
    //     requestBody: true,
    //     responseBody: true,
    //     error: true,
    //   ),
    // );
  }

  ///  Category
  @override
  Future<CategoryModel> getCategory() async {
    return _handleRequest<CategoryModel>(
      () => _dio.get(ApiEndpoint.categoryList),
      (dynamic data) => CategoryModel.fromJson(data),
      'Category',
    );
  }

  // @override
  // Future<ProductListModel> getProduct({
  //   String? sort,
  //   String? filterType,
  //   String? filterSize,
  //   String? filterColor,
  //   int? categoryId,
  //   int? subCategoryId,
  //   int? collectionId,
  //   int? brandId,
  //   int? storeId,
  //   int? page,
  // }) async {
  //   final query = {
  //     'sort': sort,
  //     'filter_type': filterType,
  //     'filter_size': filterSize,
  //     'filter_color': filterColor,
  //     'category_id': categoryId,
  //     'sub_category_id': subCategoryId,
  //     'collection_id': collectionId,
  //     'brand_id': brandId,
  //     'store_id': storeId,
  //     'page': page,
  //   }..removeWhere((key, value) => value == null);
  //
  //   return _handleRequest(
  //         () => _dio.post(ApiEndpoint.productList, queryParameters: query),
  //         (data) => ProductListModel.fromJson(data),
  //   );
  // }
}

Future<T> _handleRequest<T>(
  Future<Response> Function() request,
  T Function(dynamic data) mapper,
  String apiName,
) async {
  try {
    debugPrint('Api Name: $apiName');
    final response = await request();
    return mapper(response.data);
  } on DioException catch (e) {
    throw ApiException.fromDio(e);
  } catch (e) {
    throw ApiException('Unexpected error: $e');
  }
}
