import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/core/widgets/custom_dilog.dart';
import 'package:next_buy/features/auth/singin/controller/sing_in_controller.dart';
import 'package:next_buy/routes/app_routes.dart';

import '../../../core/core.dart';
import '../widgets/profile_header_widget.dart';
import '../widgets/profile_settings_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final maxWidth = getValue<double>(
      mobile: double.infinity,
      tablet: 640,
      desktop: 720,
    );
    final singInController = Get.put(SingInController());
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.padding16.r),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileHeaderWidget(),
              SizedBox(height: AppDimensions.space32.h),
              const ProfileSettingsSectionWidget(),
              SizedBox(height: AppDimensions.space32.h),
              CustomButton(
                text: AppStrings.logout.tr,
                icon: Icons.logout_rounded,
                color: colors.error.withValues(alpha: 0.1),
                textColor: colors.error,
                onPressed: () {
                  customDialog(
                    title: "Are You Sure",
                    message: "Your Account LogOut",
                    onConfirm: () {
                      singInController.getSingOut();
                    },
                  );
                },
              ),

              AppDimensions.space12.h.verticalSpace,

              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.adminAddProductScreen);
                },
                child: Container(
                  height: 55.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radius16.r,
                    ),
                    color: AppColors.primary,
                  ),
                  child: Center(child: CustomText(text: "Product Add")),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
