import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:next_buy/core/core.dart';

class CategoryItem extends StatelessWidget {
  final Color? boxColor;
  final String? imagePath;
  final String? productName;
  final VoidCallback? onTap;
  const CategoryItem({
    super.key,
    this.boxColor,
    this.imagePath,
    this.productName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(
          right: AppDimensions.padding8.w,
          left: AppDimensions.padding4.w,
        ),
        child: Column(
          children: [
            Container(
              height: 60.h,
              width: 60.w,
              decoration: BoxDecoration(
                border: BoxBorder.all(color: AppColors.primary, width: 3.0),
                shape: BoxShape.circle,
                color: boxColor ?? const Color(0xFF0A9218),
                image: DecorationImage(
                  image: NetworkImage(
                    imagePath ??
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSW_QbL-r89W7AQfkIprqvYk0wrvaKlDEY4zb-Sj97ifTrq-a0gp1lYY8Y&s=10",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            AppDimensions.space4.h.verticalSpace,
            CustomText(
              text: productName ?? "Category Name",
              style: AppTextStyles.body3,
            ),
          ],
        ),
      ),
    );
  }
}
