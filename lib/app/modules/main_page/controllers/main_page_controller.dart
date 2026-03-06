import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../cart/views/cart_view.dart';
import '../../home/controllers/home_controller.dart';
import '../../home/views/home_view.dart';
import '../../my_orders/views/my_orders_view.dart';
import '../../profile/views/profile_view.dart';

class MainPageController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final userName = "User".obs;
  final userEmail = "User@gmail.com".obs;
  final count = 0.obs;
  final selectedTab = 0.obs;
  final cartItemCount = 0.obs;

  List pageList = [
    const HomeView(),
    const CartView(),
    const MyOrdersView(),
    const ProfileView(),
  ];

  void changeTab(int index) {
    selectedTab.value = index;
  }

  List<String> navItems = [
    'assets/icons/home_fill_icon.svg',
    // 'assets/icons/messageFill_icon.svg',
    'assets/icons/cart_fill_icon.svg',
    'assets/icons/order_fill_icon.svg',
    'assets/icons/person_fill_icon.svg',
  ];

  @override
  void onInit() {
    // TODO: implement onInit
    Get.put(HomeController());
    super.onInit();
  }
}
