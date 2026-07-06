import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/core.dart';

/// The gradient profile header card showing avatar, name, and email.
class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final avatarSize = getValue<double>(
      mobile: AppDimensions.avatarSize,
      tablet: 90,
      desktop: 110,
    );
    final nameSize = getValue<double>(
      mobile: AppDimensions.font20,
      tablet: AppDimensions.font24,
      desktop: 28,
    );
    final emailSize = getValue<double>(
      mobile: AppDimensions.font14,
      tablet: AppDimensions.font15,
      desktop: AppDimensions.font16,
    );

    return Container(
      padding: EdgeInsets.all(AppDimensions.padding20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radius16.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: avatarSize.r,
            height: avatarSize.r,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: AppDimensions.borderWidthExtraThick,
              ),
            ),
            child: Icon(
              Icons.person,
              size: AppDimensions.icon32.r,
              color: colors.primary,
            ),
          ),
          SizedBox(width: AppDimensions.space12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'John Doe',
                  fontSize: nameSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                CustomText(
                  text: 'johndoe@example.com',
                  fontSize: emailSize,
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
