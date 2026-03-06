import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:quick_cart/app/core/network/api_service.dart';
import 'package:quick_cart/app/core/utils/logger.dart';

import '../../../data/models/category_model.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController
  final ApiServices apiService = ApiServices();

  ///   Category
  final categoryList = <Category>[].obs;
  final isCategoryLoading = false.obs;

  /// Fetch Category
  void fetchCategory() async {
    try {
      isCategoryLoading.value = true;
      final response = await apiService.getCategory();
      Log.i(response.toJson());
      categoryList.value = response.data!;
    } catch (e) {
      Log.e(e);
    } finally {
      isCategoryLoading.value = false;
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    fetchCategory();
    super.onInit();
  }
}
