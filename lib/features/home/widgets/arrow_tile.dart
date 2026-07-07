import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_styles.dart';
import '../../../core/widgets/custom_text.dart';

class ArrowTile extends StatelessWidget {
  final String? title;
  final IconData? iconData;
  final VoidCallback? onTap;
  const ArrowTile({super.key, this.title, this.iconData, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppDimensions.padding16.w,
        right: AppDimensions.padding16.w,
        top: AppDimensions.padding20.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(text: title ?? "Categories", style: AppTextStyles.title2),
          IconButton(
            onPressed: onTap,
            icon: Icon(
              iconData ?? Icons.arrow_forward_ios_sharp,
              size: AppDimensions.icon20.sp,
              color: AppColors.black.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
