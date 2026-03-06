import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/dialog_utils.dart';
import '../../../core/widgets/badge_icon.dart';
import '../../../core/widgets/custom_svg_image.dart';
import '../../home/controllers/home_controller.dart';
import '../controllers/main_page_controller.dart';

class MainPageView extends GetView<MainPageController> {
  const MainPageView({super.key});

  // Future<void> _launchURL(String url) async {
  //   if (await canLaunchUrl(Uri.parse(url))) {
  //     await launchUrl(Uri.parse(url));
  //   } else {
  //     throw 'Could not launch $url';
  //   }
  // }


  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {
        DialogUtils.showDialog(
          dismissOnTouchOutside: true,
          context: context,
          title: 'Exit App',
          description: 'Are you sure, you want to exit from the app?',
          okText: 'Exit',
          okOnPress: () {
            Get.back();
            SystemNavigator.pop(); // exit app safely
          },
          cancelText: 'Cancel',
          cancelOnPress: () {
            Get.back();
          },
        );
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          extendBody: true,
          key: controller.scaffoldKey,
          body: Obx(() => controller.pageList[controller.selectedTab.value]),
          bottomNavigationBar: Container(
            height: 65.h,
            width: Get.width,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 3.r)],
            ),
            child: Obx(() {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: List.generate(
                  controller.navItems.length,
                      (index) => Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        splashColor: Colors.grey.withAlpha(60),
                        highlightColor: Colors.grey.withAlpha(10),
                        onTap: () => controller.changeTab(index),
                        child: SizedBox(
                          width: double.infinity,
                          height: double.infinity,
                          child: Center(
                            child:
                            index == 1
                                ? BadgeIcon(
                              count:
                             "2",
                              icon: customSvgImage(
                                imagePath: controller.navItems[index],
                                color:
                                controller.selectedTab.value == index
                                    ? AppTheme.primaryColor
                                    : Colors.grey.shade600,
                                height:
                                controller.selectedTab.value == index
                                    ? 27.h
                                    : 20.h,
                                width:
                                controller.selectedTab.value == index
                                    ? 27.h
                                    : 22.h,
                              ),
                            )
                                : index == 2
                                ? BadgeIcon(
                              count:
                             "0",
                              icon: customSvgImage(
                                imagePath: controller.navItems[index],
                                color:
                                controller.selectedTab.value == index
                                    ? AppTheme.primaryColor
                                    : Colors.grey.shade600,
                                height:
                                controller.selectedTab.value == index
                                    ? 27.h
                                    : 20.h,
                                width:
                                controller.selectedTab.value == index
                                    ? 27.h
                                    : 22.h,
                              ),
                            )
                                : customSvgImage(
                              imagePath: controller.navItems[index],
                              color:
                              controller.selectedTab.value == index
                                  ? AppTheme.primaryColor
                                  : Colors.grey.shade600,
                              height:
                              controller.selectedTab.value == index
                                  ? 27.h
                                  : 20.h,
                              width:
                              controller.selectedTab.value == index
                                  ? 27.h
                                  : 22.h,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

