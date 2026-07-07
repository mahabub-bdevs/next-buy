import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:next_buy/features/home/controller/home_controller.dart';
import 'package:next_buy/routes/app_routes.dart';
import '../../../core/core.dart';
import '../widgets/arrow_tile.dart';
import '../widgets/category_item.dart';
import '../widgets/product_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColors.black.withValues(alpha: 0.1),
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.white,
          backgroundColor: AppColors.primary,
          onRefresh: () async {
            await controller.getSliderData();
            await controller.getCategoryList();
            await controller.refreshProductList();
          },
          child: CustomScrollView(
            controller: controller.scrollController,
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    // Carousel Slider Section
                    Obx(() {
                      if (controller.sliderData.isEmpty) {
                        return const SizedBox(
                          height: 180,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      return CarouselSlider(
                        items: controller.sliderData.map((item) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radius16.r,
                            ),
                            child: Image.network(
                              item['image'] ?? '',
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(Icons.broken_image),
                                );
                              },
                            ),
                          );
                        }).toList(),
                        options: CarouselOptions(
                          height: 180.h,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          viewportFraction: 0.9,
                          autoPlayAnimationDuration: const Duration(
                            milliseconds: 1500,
                          ),
                          clipBehavior: Clip.antiAlias,
                          onPageChanged: (index, reason) {
                            controller.currentIndex.value = index;
                          },
                        ),
                      );
                    }),

                    const ArrowTile(title: "Categories"),
                    AppDimensions.space16.h.verticalSpace,

                    Obx(() {
                      if (controller.categoryData.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          children: List.generate(
                            controller.categoryData.length,
                            (index) {
                              final category = controller.categoryData[index];
                              return Padding(
                                padding: EdgeInsets.only(right: 12.w),
                                child: CategoryItem(
                                  boxColor: category.color,
                                  imagePath: category.imageUrl,
                                  productName: category.name,
                                  onTap: () {},
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    }),

                     ArrowTile(title: "Featured products (${controller.refreshProductList.toString()})"),
                    AppDimensions.space8.h.verticalSpace,
                  ],
                ),
              ),

              Obx(() {
                if (controller.productItem.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Text("")),
                  );
                }

                return SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: 0.65,
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final productData = controller.productItem[index];

                      return ProductItem(
                        onTap: () {
                          Get.toNamed(
                            AppRoutes.productDetailsScreen,
                            arguments: {
                              "controller": controller,
                              "productData": productData,
                              "index": index,
                            },
                          );
                        },
                        favoriteIcon: IconButton(
                          onPressed: () {
                            controller.toggleFavorite(productData.id);
                          },
                          icon: productData.isFavorite
                              ? const Icon(Icons.favorite, color: AppColors.red)
                              : const Icon(
                                  Icons.favorite_border,
                                  color: AppColors.black,
                                ),
                        ),
                        productName: productData.name,
                        productImagePath: productData.imageUrl,
                        productPrice: productData.price.toString(),
                        productOldPrice: productData.oldPrice == null
                            ? ""
                            : productData.oldPrice.toString(),
                        productWidth: productData.weight,
                      );
                    }, childCount: controller.productItem.length),
                  ),
                );
              }),

              SliverToBoxAdapter(
                child: Obx(() {
                  if (controller.isPageLoading.value) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (!controller.hasMoreData.value &&
                      controller.productItem.isNotEmpty) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: const Center(
                        child: Text(
                          "No more products available",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
