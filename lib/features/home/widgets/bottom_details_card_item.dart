import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/core/core.dart';
import 'package:next_buy/features/home/controller/home_controller.dart';

class BottomDetailsCardItem extends StatelessWidget {
  final String? price;
  final String? productName;
  final String? productWidth;
  final String? rating;
  final String? review;
  final String? productDescription;
  final Widget? quantity;
  final VoidCallback? onCartTap;
  final Widget? favoriteIcon;
  const BottomDetailsCardItem({
    super.key,
    this.price,
    this.productName,
    this.productWidth,
    this.rating,
    this.review,
    this.productDescription,
    this.quantity,
    this.onCartTap,
    this.favoriteIcon,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: price ?? "Price",
              style: AppTextStyles.body3.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: AppDimensions.font15.sp,
              ),
            ),
            favoriteIcon ??
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.favorite_border,
                    size: AppDimensions.icon24.sp,
                    color: AppColors.black,
                  ),
                ),
          ],
        ),

        CustomText(
          text: productName ?? "Product Name",
          style: AppTextStyles.title1,
        ),
        CustomText(text: productWidth ?? "5KG", style: AppTextStyles.body8),
        AppDimensions.space4.h.verticalSpace,
        Row(
          children: [
            CustomText(
              text: rating ?? "5.0",
              style: AppTextStyles.body4.copyWith(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  Icons.star,
                  size: AppDimensions.icon16.sp,
                  color: AppColors.warning,
                );
              }),
            ),

            CustomText(text: "($review reviews)"),
          ],
        ),
        AppDimensions.space12.h.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Obx(
                () => CustomText(
                  text: productDescription ?? "Product Description",
                  style: AppTextStyles.body4,
                  overflow: controller.descriptionLine.value
                      ? null
                      : TextOverflow.ellipsis,
                  maxLines: controller.descriptionLine.value ? null : 3,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                controller.descriptionLine.value =
                    !controller.descriptionLine.value;
              },
              child: Obx(
                () => CustomText(
                  text: controller.descriptionLine.value ? "...." : "More",
                  style: AppTextStyles.body4.copyWith(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        AppDimensions.space12.h.verticalSpace,

        quantity!,
        AppDimensions.space12.h.verticalSpace,
        AppDimensions.space8.h.verticalSpace,
        InkWell(
          onTap: onCartTap,
          child: Container(
            height: 60.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimensions.radius12.r),
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.4),
                  AppColors.primary,
                ],
                begin: AlignmentGeometry.centerLeft,
                end: AlignmentGeometry.bottomRight,
              ),
            ),
            child: Stack(
              alignment: AlignmentGeometry.center,
              children: [
                CustomText(
                  text: "Add To Cart",
                  style: AppTextStyles.title4.copyWith(color: AppColors.white),
                ),
                Positioned(
                  right: 20,
                  child: Icon(
                    Icons.card_travel,
                    size: AppDimensions.icon32,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        AppDimensions.space24.h.verticalSpace,
      ],
    );
  }
}
