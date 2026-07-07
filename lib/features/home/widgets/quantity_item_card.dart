import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/core/core.dart';

class QuantityItemCard extends StatelessWidget {
  final VoidCallback? incrementCount;
  final VoidCallback? decrementCount;
  final Widget? value;
  const QuantityItemCard({
    super.key,
    this.incrementCount,
    this.decrementCount,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.only(
        left: AppDimensions.padding12.w,
        right: AppDimensions.padding12.w,
      ),
      height: 60.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radius10.r),
        color: AppColors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(text: "Quantity", style: AppTextStyles.body2),
          SizedBox(
            child: Row(
              children: [
                IconButton(
                  onPressed: decrementCount,
                  icon: Icon(
                    Icons.remove,
                    size: AppDimensions.icon32.sp,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(
                  height: 60.h,
                  child: VerticalDivider(
                    color: AppColors.border,
                    thickness: 3.0,
                  ),
                ),
                AppDimensions.space8.w.horizontalSpace,
                value!,
                AppDimensions.space8.w.horizontalSpace,
                SizedBox(
                  height: 60.h,
                  child: VerticalDivider(
                    color: AppColors.border,
                    thickness: 3.0,
                  ),
                ),
                IconButton(
                  onPressed: incrementCount,
                  icon: Icon(
                    Icons.add,
                    size: AppDimensions.icon32.sp,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
