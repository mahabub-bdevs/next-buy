import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:next_buy/core/core.dart';

class ImagePickerItem extends StatelessWidget {
  final VoidCallback onTap;
  final Widget image;
  const ImagePickerItem({super.key, required this.onTap, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(AppDimensions.radius10.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsetsGeometry.only(left: 12),
            height: 55.h,
            width: 90.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimensions.radius8.r),
              color: AppColors.white,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppDimensions.radius8.r),
              child: SizedBox(height: 55.h, width: 90.w, child: image),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: AppDimensions.padding32.w),
            child: GestureDetector(
              onTap: onTap,
              child: Icon(Icons.add, size: AppDimensions.icon32.sp),
            ),
          ),
        ],
      ),
    );
  }
}
