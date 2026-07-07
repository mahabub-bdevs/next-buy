import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/core/core.dart';
import 'package:next_buy/features/home/controller/home_controller.dart';
import 'package:next_buy/features/home/model/product_model.dart';

import '../widgets/bottom_details_card_item.dart';
import '../widgets/quantity_item_card.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args = Get.arguments;

    final HomeController homeController = args['controller'];
    final ProductModel product = args['productData'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: CustomText(text: ""),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back,
            size: AppDimensions.icon24.sp,
            color: AppColors.black,
          ),
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsetsGeometry.only(
                left: AppDimensions.padding8.w,
                right: AppDimensions.padding8.w,
              ),
              height: 324.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radius16.r),
                color: AppColors.primary.withValues(alpha: 0.2),
                image: DecorationImage(
                  image: NetworkImage(product.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            AppDimensions.space12.h.verticalSpace,

            Expanded(
              child: Container(
                padding: EdgeInsetsGeometry.only(
                  top: AppDimensions.padding12.h,
                  left: AppDimensions.padding12.w,
                  right: AppDimensions.padding12.w,
                ),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppDimensions.radius20.r),
                    topRight: Radius.circular(AppDimensions.radius20.r),
                  ),
                ),
                child: SingleChildScrollView(
                  child: BottomDetailsCardItem(
                    productWidth: product.weight,
                    productName: product.name,
                    price: product.price.toString(),
                    productDescription: product.description,
                    rating: product.rating.toString(),
                    review: product.reviewCount.toString(),
                    favoriteIcon: IconButton(
                      onPressed: () {
                        homeController.toggleFavorite(product.id);
                      },
                      icon: product.isFavorite
                          ? Icon(Icons.favorite, color: AppColors.red)
                          : Icon(Icons.favorite_border),
                    ),
                    quantity: QuantityItemCard(
                      decrementCount: () {
                        homeController.decrementQuantity(product.id);
                      },
                      incrementCount: () {
                        homeController.incrementQuantity(product.id);
                      },
                      value: Obx(() {
                        final currentProduct = homeController.productItem
                            .firstWhere(
                              (element) => element.id == product.id,
                              orElse: () => product,
                            );

                        return CustomText(
                          text: "0${(currentProduct.quantity).toString()}",
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
