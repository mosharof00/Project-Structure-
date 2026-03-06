import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:quick_cart/app/core/extensions/sizedbox_extension.dart';
import 'package:quick_cart/app/core/theme/app_theme.dart';
import 'package:quick_cart/app/core/widgets/app_text_style.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      body: Align(
        alignment: Alignment.center,
        child: TextButton(
          onPressed: () {
            controller.fetchCategory();
          },
          child: AppTextStyle(text: "Get category"),
        ),
      ),
    );
  }
}
