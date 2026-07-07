import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/core.dart';
import '../controller/main_controller.dart';

/// The curved bottom navigation bar used on mobile/tablet screens.
class MainBottomNavBar extends StatelessWidget {
  final MainController controller;

  const MainBottomNavBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Obx(
      () => CurvedNavigationBar(
        index: controller.currentIndex.value,
        backgroundColor: Colors.transparent,
        color: colors.primary,
        buttonBackgroundColor: colors.primary,
        height: 70.h,
        animationCurve: Curves.decelerate,
        animationDuration: Duration(milliseconds: 300),
        items: [
          CurvedNavigationBarItem(
            child: Icon(
              Icons.home_outlined,
              color: Colors.white,
              size: AppDimensions.icon24.sp,
            ),
            label: AppStrings.tabHome.tr,
            labelStyle: const TextStyle(color: Colors.white),
          ),
          CurvedNavigationBarItem(
            child: Icon(
              Icons.card_giftcard_sharp,
              color: Colors.white,
              size: AppDimensions.icon24.sp,
            ),
            label: "Cart",
            labelStyle: const TextStyle(color: Colors.white),
          ),
          CurvedNavigationBarItem(
            child: Icon(
              Icons.favorite_border,
              color: Colors.white,
              size: AppDimensions.icon24.sp,
            ),
            label: "Favorite",
            labelStyle: const TextStyle(color: Colors.white),
          ),
          CurvedNavigationBarItem(
            child: Icon(
              Icons.bookmark_outline_rounded,
              color: Colors.white,
              size: AppDimensions.icon24.sp,
            ),
            label: AppStrings.tabSaved.tr,
            labelStyle: const TextStyle(color: Colors.white),
          ),
          CurvedNavigationBarItem(
            child: Icon(
              Icons.person_outline_rounded,
              color: Colors.white,
              size: AppDimensions.icon24.sp,
            ),
            label: AppStrings.tabProfile.tr,
            labelStyle: const TextStyle(color: Colors.white),
          ),
        ],
        onTap: controller.changeTabIndex,
      ),
    );
  }
}
