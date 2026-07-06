import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/core.dart';
import '../../../core/utils/app_images.dart';
import '../../../core/widgets/custom_image_view.dart';
import '../controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.find<SplashController>();
    final indicatorHeightSize = getValue<double>(
      mobile: AppDimensions.splashIconHeight,
      tablet: 150,
      desktop: 200,
    );
    final indicatorWidthSize = getValue<double>(
      mobile: AppDimensions.splashIconWidth,
      tablet: 250,
      desktop: 300,
    );

    return Scaffold(
      backgroundColor: context.appColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: indicatorHeightSize.r,
              width: indicatorWidthSize.r,
              child: const CustomImageView(imagePath: ImagePath.logo),
            ),
          ],
        ),
      ),
    );
  }
}
