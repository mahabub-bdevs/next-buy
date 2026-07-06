import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/routes/app_routes.dart';

import '../../../../core/core.dart';
import '../../../../core/utils/app_images.dart';
import '../controller/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
    final colors = context.appColors;

    final maxWidth = getValue<double>(
      mobile: double.infinity,
      tablet: 480,
      desktop: 520,
    );

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 500.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.primary,
              image: DecorationImage(
                image: AssetImage(ImagePath.loginHeaderImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Container(
              height: 550,
              padding: EdgeInsetsGeometry.only(
                top: AppDimensions.padding12.h,
                left: AppDimensions.padding12.w,
                right: AppDimensions.padding12.w,
              ),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(AppDimensions.radius20.r),
                  topLeft: Radius.circular(AppDimensions.radius20.r),
                ),
                color: AppColors.white.withValues(alpha: 0.9),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: AppStrings.welcomeBack.tr,
                    style: AppTextStyles.title1.copyWith(
                      color: AppColors.black,
                      fontSize: AppDimensions.font24.sp,
                    ),
                  ),
                  AppDimensions.space4.h.verticalSpace,
                  CustomText(
                    text: AppStrings.signInToYourAccount.tr,
                    style: AppTextStyles.title3.copyWith(
                      fontWeight: FontWeight.normal,
                      color: AppColors.body,
                    ),
                  ),
                  AppDimensions.space24.h.verticalSpace,
                  CustomTextField(
                    controller: controller.emailController,
                    hintText: "Enter Your Email",
                  ),
                  AppDimensions.space4.h.verticalSpace,
                  CustomTextField(
                    controller: controller.passwordController,
                    hintText: "Enter Your Password",
                  ),
                  AppDimensions.space24.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            Obx(
                              () => SizedBox(
                                height: 24.w,
                                width: 24.w,
                                child: Checkbox(
                                  value: controller.rememberMe.value,
                                  onChanged: controller.onToggleRemember,
                                  activeColor: colors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            CustomText(
                              text: AppStrings.rememberMe.tr,
                              style: AppTextStyles.body8,
                            ),
                          ],
                        ),
                      ),
                      CustomText(
                        text: AppStrings.forgotPassword.tr,
                        style: AppTextStyles.body1.copyWith(
                          color: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                  AppDimensions.space16.h.verticalSpace,
                  Obx(
                    () => CustomButton(
                      text: controller.isLoading.value
                          ? "Loading......"
                          : AppStrings.login.tr,
                      onPressed: () {
                        controller.login();
                      },
                    ),
                  ),
                  AppDimensions.space16.h.verticalSpace,
                  Align(
                    alignment: AlignmentGeometry.center,
                    child: Text.rich(
                      textAlign: TextAlign.center,
                      TextSpan(
                        children: [
                          TextSpan(
                            text: AppStrings.notHaveAnAccount.tr,
                            style: AppTextStyles.body3,
                          ),
                          TextSpan(
                            text: AppStrings.signUp.tr,
                            style: AppTextStyles.body2.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(AppRoutes.singIn);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
