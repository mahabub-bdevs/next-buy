import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:next_buy/core/core.dart';

class ProductItem extends StatelessWidget {
  final String? productImagePath;
  final String? productPrice;
  final String? productName;
  final String? productWidth;
  final String? productOldPrice;
  final VoidCallback? onTap;
  final Widget? favoriteIcon;
  const ProductItem({
    super.key,
    this.productImagePath,
    this.productPrice,
    this.productName,
    this.productWidth,
    this.productOldPrice,
    this.onTap,
    this.favoriteIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 290.h,
        width: 185.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.radius16.r),
          color: AppColors.white,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: AppDimensions.padding12.h,
                left: AppDimensions.padding8.w,
                right: AppDimensions.padding8.w,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 94.h,
                    width: 91.w,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          productImagePath ??
                              "https://img.magnific.com/free-psd/vibrant-vegetable-harvest-colorful-collection-fresh-produce_191095-79960.jpg?semt=ais_hybrid&w=740&q=80",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  AppDimensions.space8.h.verticalSpace,
                  CustomText(text: productPrice ?? "Price : 25.0"),
                  AppDimensions.space8.h.verticalSpace,
                  CustomText(
                    text: productName ?? "Product Name Is  Vegetable",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.body2.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  AppDimensions.space8.h.verticalSpace,
                  CustomText(text: productWidth ?? " 1dbf"),
                  AppDimensions.space4.h.verticalSpace,
                  Text(
                    productOldPrice ?? "Old Price : 252",
                    style: AppTextStyles.body3.copyWith(
                      decoration: TextDecoration.lineThrough,
                      decorationColor: AppColors.black,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child:
                  favoriteIcon ??
                  Icon(
                    Icons.favorite_border,
                    color: AppColors.black.withValues(alpha: 0.7),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
