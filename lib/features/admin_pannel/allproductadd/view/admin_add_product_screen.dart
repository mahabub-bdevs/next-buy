import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/core/core.dart';
import 'package:next_buy/features/admin_pannel/allproductadd/controller/admin_product_add_controller.dart';

class AdminAddProductScreen extends StatelessWidget {
  const AdminAddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AdminProductAddController>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: CustomText(text: "Add Product ", style: AppTextStyles.title1),
        leading: Padding(
          padding: EdgeInsets.only(left: AppDimensions.space12.w),
          child: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(
              Icons.arrow_back_ios,
              size: AppDimensions.icon24.sp,
              color: AppColors.black,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: AppDimensions.padding20.w,
          right: AppDimensions.padding20.w,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(5.r),
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    dashPattern: [10, 5],
                    strokeWidth: 4,
                    radius: Radius.circular(16),
                    color: AppColors.black.withValues(alpha: 0.7),
                  ),
                  child: Obx(
                    () => Container(
                      width: double.infinity,
                      height: 180.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radius12.r,
                        ),
                        color: AppColors.border.withValues(alpha: 0.5),

                        image: controller.pickedImage.value != null
                            ? DecorationImage(
                                image: FileImage(controller.pickedImage.value!),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (controller.pickedImage.value == null) ...[
                              InkWell(
                                onTap: () {
                                  controller.pickImageFromGallery();
                                },
                                child: Container(
                                  height: 80.h,
                                  width: 80.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.secondary.withValues(
                                      alpha: 0.6,
                                    ),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.image,
                                      size: AppDimensions.icon32.sp,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ),

                              AppDimensions.space8.h.verticalSpace,

                              CustomText(
                                text: "Added Your Product Image",
                                style: AppTextStyles.body5,
                              ),
                            ] else ...[
                              InkWell(
                                onTap: () {
                                  controller.pickImageFromGallery();
                                },
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 180.h,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              AppDimensions.space16.h.verticalSpace,
              CustomTextField(
                controller: controller.productNameClt,
                hintText: "Enter Your Product Name",
                levelText: "Product Name",
              ),
              AppDimensions.space8.h.verticalSpace,
              CustomTextField(
                controller: controller.productPriceClt,
                hintText: "Enter Your Product Price",
                levelText: "Product Price",
              ),
              AppDimensions.space8.h.verticalSpace,
              CustomTextField(
                controller: controller.productDescriptionClt,
                hintText: "Enter Your Product Description",
                levelText: "Product Description",
                minLines: 4,
                maxLines: 6,
              ),
              AppDimensions.space8.h.verticalSpace,
              CustomTextField(
                controller: controller.productOldPriceClt,
                hintText: "Enter Your Product Old Price",
                levelText: "Product Old Price",
              ),
              AppDimensions.space8.h.verticalSpace,
              CustomTextField(
                controller: controller.productWidthClt,
                hintText: "Enter Your Product width",
                levelText: "Product Width",
              ),
              AppDimensions.space8.h.verticalSpace,
              CustomTextField(
                controller: controller.productStockCount,
                hintText: "Enter Your Product Stock Count",
                levelText: "Product Stock Count",
              ),
              AppDimensions.space16.h.verticalSpace,
              Obx(
                () => CustomButton(
                  text: controller.isLoading.value
                      ? "Loading...."
                      : "Add Product",
                  onPressed: () {
                    controller.getProduct();
                  },
                ),
              ),
              AppDimensions.space16.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
