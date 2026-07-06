import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_buy/features/main/widgets/main_bottom_nav_bar.dart';
import 'package:next_buy/features/main/widgets/main_navigation_rail.dart';
import '../../../core/core.dart';
import '../controller/main_controller.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainController>();

    return Scaffold(
      // appBar: MainAppBar(controller: controller),
      body: Row(
        children: [
          if (isDesktop) MainNavigationRail(controller: controller),

          Expanded(
            child: Obx(() => controller.screens[controller.currentIndex.value]),
          ),
        ],
      ),

      bottomNavigationBar: isDesktop
          ? null
          : MainBottomNavBar(controller: controller),
    );
  }
}
