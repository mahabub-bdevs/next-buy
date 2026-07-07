import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/core/core.dart';
import 'package:next_buy/core/utils/app_images.dart';
import 'package:next_buy/features/auth/singin/controller/sing_in_controller.dart';
import 'package:next_buy/features/auth/singin/widgets/image_picker_item.dart';
import 'package:next_buy/routes/app_routes.dart';

class SingInScreen extends StatelessWidget {
  const SingInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SingInController>();
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: CustomText(
          text: AppStrings.createAccount.tr,
          style: AppTextStyles.heading5.copyWith(color: AppColors.primary),
        ),

        leading: Padding(
          padding: EdgeInsets.only(left: AppDimensions.padding12.w),
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: AppDimensions.icon24.sp,
              color: AppColors.white,
            ),
          ),
        ),
      ),
      body: Stack(
        clipBehavior: Clip.none,

        children: [
          Container(
            height: 520.h,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(ImagePath.registerHeaderImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Positioned(
              bottom: 0,
              left: 0,
              right: 0,

              child: Container(
                width: double.infinity,
                height: 650,
                padding: EdgeInsetsGeometry.only(
                  top: AppDimensions.padding20.h,
                  left: AppDimensions.padding12.w,
                  right: AppDimensions.padding12.w,
                ),
                decoration: BoxDecoration(
                  color: AppColors.body.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppDimensions.radius20.r),
                    topRight: Radius.circular(AppDimensions.radius20.r),
                  ),
                ),
                child: Form(
                  key: controller.globalKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "Create account",
                        style: AppTextStyles.heading3.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      CustomText(
                        text: "Quickly create account",
                        style: AppTextStyles.title1.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      AppDimensions.space12.h.verticalSpace,
                      Obx(
                        () => ImagePickerItem(
                          onTap: () {
                            controller.pickImageFromGallery();
                          },
                          image: controller.pickedImage.value != null
                              ? Image.file(
                                  controller.pickedImage.value!,
                                  fit: BoxFit.cover,
                                )
                              : Image.network(
                                  "https://img.magnific.com/free-photo/handsome-bearded-guy-posing-against-white-wall_273609-20597.jpg?semt=ais_hybrid&w=740&q=80",
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                      AppDimensions.space12.h.verticalSpace,
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              prefixIcon: Icon(Icons.person),
                              controller: controller.fastNameClt,
                              hintText: "Fast Name",
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Fast Name required";
                                }
                                return null;
                              },
                            ),
                          ),
                          AppDimensions.space8.w.horizontalSpace,
                          Expanded(
                            child: CustomTextField(
                              prefixIcon: Icon(Icons.person),
                              controller: controller.lastNameClt,
                              hintText: "Last Name",
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Last Name required";
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),

                      AppDimensions.space8.h.verticalSpace,
                      CustomTextField(
                        prefixIcon: Icon(Icons.email),
                        controller: controller.emailClt,
                        keyboardType: TextInputType.emailAddress,
                        hintText: "Enter Your Email",
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Email required";
                          }

                          if (!GetUtils.isEmail(value.trim())) {
                            return "Enter a Valid Email";
                          }
                          return null;
                        },
                      ),
                      AppDimensions.space8.h.verticalSpace,
                      Obx(
                        () => CustomTextField(
                          prefixIcon: Icon(Icons.lock),
                          isPassword: true,
                          obscureText: controller.isObscure.value,
                          onTogglePassword: controller.onToggleObscure,
                          controller: controller.passwordClt,
                          hintText: "Enter Your Password",
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Password is required";
                            }
                            if (value.length > 8) {
                              return "Password Must 8 cerectrs";
                            }
                            return null;
                          },
                        ),
                      ),
                      AppDimensions.space16.h.verticalSpace,
                      Obx(
                        () => CustomButton(
                          text: controller.isLoading.value
                              ? "Loading....."
                              : AppStrings.signup.tr,
                          onPressed: () {
                            controller.isLoading.value
                                ? null
                                : controller.getSingIn();
                          },
                        ),
                      ),
                      AppDimensions.space24.h.verticalSpace,
                      Align(
                        alignment: AlignmentGeometry.center,
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: AppStrings.alreadyAnAccount.tr,
                                style: AppTextStyles.body3.copyWith(
                                  color: AppColors.white.withValues(alpha: 0.7),
                                ),
                              ),

                              TextSpan(
                                text: AppStrings.signup.tr,
                                style: AppTextStyles.body2.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.toNamed(AppRoutes.login);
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
            ),
          ),
        ],
      ),
    );
  }
}
