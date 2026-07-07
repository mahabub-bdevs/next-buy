import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_buy/features/home/model/category_model.dart';
import 'package:next_buy/features/home/model/product_model.dart';

class HomeController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxList sliderData = [].obs;
  final RxInt currentIndex = 0.obs;

  final RxList<CategoryModel> categoryData = <CategoryModel>[].obs;

  final RxList<ProductModel> productItem = <ProductModel>[].obs;

  final RxBool descriptionLine = false.obs;

  final ScrollController scrollController = ScrollController();
  final RxInt currentPage = 1.obs;
  final RxBool isPageLoading = false.obs;
  final RxBool hasMoreData = true.obs;
  final int documentLimit = 10;

  void toggleDescriptionLine() {
    descriptionLine.value = !descriptionLine.value;
  }

  @override
  void onInit() {
    getSliderData();
    getCategoryList();

    // প্রথমবার স্ক্রিন ওপেন হলে ১ম পেজ (১ থেকে ১০ নম্বর ডাটা) লোড হবে
    fetchProducts(page: currentPage.value);

    setupScrollListener();
    super.onInit();
  }

  // ==== স্ক্রল লিসেনার (১ বার ধাক্কাতেই স্মুথ কাজ করার জন্য) ====
  void setupScrollListener() {
    scrollController.addListener(() {
      double triggerPosition = scrollController.position.maxScrollExtent - 100;

      if (scrollController.position.pixels >= triggerPosition) {
        if (!isPageLoading.value && hasMoreData.value) {
          currentPage.value++; // পেজ নম্বর ১ বাড়বে (যেমন: পেজ ২)
          fetchProducts(page: currentPage.value); // নতুন পেজের জন্য মেথড কল হবে
        }
      }
    });
  }


  Future<void> refreshProductList() async {
    currentPage.value = 1;
    hasMoreData.value = true;
    productItem.clear();
    await fetchProducts(page: currentPage.value);
  }

  Future<void> fetchProducts({required int page}) async {
    try {
      if (page == 1) {
        isLoading.value = true;
      } else {
        isPageLoading.value = true;
      }


      await Future.delayed(const Duration(seconds: 2));


      List<ProductModel> allMockProducts = [

        const ProductModel(
          id: "1",
          name: "Organic Lemons",
          description: "Organic Mountain lemons...",
          price: 2.22,
          oldPrice: 3.00,
          weight: "1.50 lbs",
          rating: 4.5,
          reviewCount: 89,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTU9XZYHvgbVCqbnQbERHEhVs5PUYBu4gx7XUEX7c2jhfhx6EZzAiyFaMnW&s=10",
          quantity: 1,
          isFavorite: false,
        ),
        const ProductModel(
          id: "2",
          name: "Fresh Red Apples",
          description: "Sweet and crisp organic red apples...",
          price: 4.50,
          oldPrice: 5.20,
          weight: "2.00 lbs",
          rating: 4.8,
          reviewCount: 120,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
          isFavorite: true,
        ),
        const ProductModel(
          id: "3",
          name: "Organic Spinach",
          description: "Freshly harvested organic spinach leaves...",
          price: 1.99,
          weight: "1.00 lbs",
          rating: 4.3,
          reviewCount: 45,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "4",
          name: "Fresh Orange Juice",
          description: "100% pure squeezed orange juice...",
          price: 3.49,
          oldPrice: 4.00,
          weight: "1 Liter",
          rating: 4.6,
          reviewCount: 72,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7F7yCZeW09gQMvNsebO8mmYgy7tES975v-4k1RZPLcM2nIloU28pfuoM&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "5",
          name: "Premium Olive Oil",
          description: "Extra virgin olive oil...",
          price: 12.99,
          oldPrice: 15.50,
          weight: "500 ml",
          rating: 4.9,
          reviewCount: 210,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "6",
          name: "Organic Bananas",
          description: "Fresh and sweet organic yellow bananas...",
          price: 1.80,
          weight: "3.00 lbs",
          rating: 4.7,
          reviewCount: 340,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "7",
          name: "Fresh Broccoli",
          description: "Nutritious green broccoli crowns...",
          price: 2.49,
          oldPrice: 2.99,
          weight: "1.20 lbs",
          rating: 4.4,
          reviewCount: 56,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "8",
          name: "Red Tomatoes",
          description: "Plump and juicy vine-ripened red tomatoes...",
          price: 2.15,
          weight: "2.00 lbs",
          rating: 4.2,
          reviewCount: 98,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "1",
          name: "Organic Lemons",
          description: "Organic Mountain lemons...",
          price: 2.22,
          oldPrice: 3.00,
          weight: "1.50 lbs",
          rating: 4.5,
          reviewCount: 89,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTU9XZYHvgbVCqbnQbERHEhVs5PUYBu4gx7XUEX7c2jhfhx6EZzAiyFaMnW&s=10",
          quantity: 1,
          isFavorite: false,
        ),
        const ProductModel(
          id: "2",
          name: "Fresh Red Apples",
          description: "Sweet and crisp organic red apples...",
          price: 4.50,
          oldPrice: 5.20,
          weight: "2.00 lbs",
          rating: 4.8,
          reviewCount: 120,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
          isFavorite: true,
        ),
        const ProductModel(
          id: "3",
          name: "Organic Spinach",
          description: "Freshly harvested organic spinach leaves...",
          price: 1.99,
          weight: "1.00 lbs",
          rating: 4.3,
          reviewCount: 45,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "4",
          name: "Fresh Orange Juice",
          description: "100% pure squeezed orange juice...",
          price: 3.49,
          oldPrice: 4.00,
          weight: "1 Liter",
          rating: 4.6,
          reviewCount: 72,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7F7yCZeW09gQMvNsebO8mmYgy7tES975v-4k1RZPLcM2nIloU28pfuoM&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "5",
          name: "Premium Olive Oil",
          description: "Extra virgin olive oil...",
          price: 12.99,
          oldPrice: 15.50,
          weight: "500 ml",
          rating: 4.9,
          reviewCount: 210,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "6",
          name: "Organic Bananas",
          description: "Fresh and sweet organic yellow bananas...",
          price: 1.80,
          weight: "3.00 lbs",
          rating: 4.7,
          reviewCount: 340,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "7",
          name: "Fresh Broccoli",
          description: "Nutritious green broccoli crowns...",
          price: 2.49,
          oldPrice: 2.99,
          weight: "1.20 lbs",
          rating: 4.4,
          reviewCount: 56,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "8",
          name: "Red Tomatoes",
          description: "Plump and juicy vine-ripened red tomatoes...",
          price: 2.15,
          weight: "2.00 lbs",
          rating: 4.2,
          reviewCount: 98,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "9",
          name: "Whole Wheat Bread",
          description: "Freshly baked healthy whole wheat bread...",
          price: 2.75,
          oldPrice: 3.20,
          weight: "400 g",
          rating: 4.5,
          reviewCount: 112,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTU9XZYHvgbVCqbnQbERHEhVs5PUYBu4gx7XUEX7c2jhfhx6EZzAiyFaMnW&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "10",
          name: "Fresh Strawberries",
          description: "Sweet, bright red, and juicy strawberries...",
          price: 4.99,
          oldPrice: 5.99,
          weight: "1.00 lbs",
          rating: 4.8,
          reviewCount: 185,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),

        // === PAGE 2 DATA (11 to 20) ===
        const ProductModel(
          id: "11",
          name: "Organic Carrots",
          description: "Crunchy and sweet organic orange carrots...",
          price: 1.60,
          weight: "2.00 lbs",
          rating: 4.6,
          reviewCount: 74,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "12",
          name: "Green Avocado",
          description: "Creamy Hass avocados...",
          price: 3.99,
          weight: "3 Units",
          rating: 4.7,
          reviewCount: 220,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "13",
          name: "Greek Yogurt",
          description: "Thick and creamy plain Greek yogurt...",
          price: 3.20,
          oldPrice: 3.80,
          weight: "500 g",
          rating: 4.5,
          reviewCount: 63,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "14",
          name: "Almond Milk",
          description: "Unsweetened vanilla flavored almond milk...",
          price: 2.99,
          weight: "1 Liter",
          rating: 4.4,
          reviewCount: 81,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "15",
          name: "Fresh Blueberries",
          description: "Antioxidant-rich fresh organic blueberries...",
          price: 5.50,
          weight: "0.50 lbs",
          rating: 4.9,
          reviewCount: 142,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "16",
          name: "Brown Eggs",
          description: "Farm-fresh, free-range organic brown eggs...",
          price: 3.80,
          oldPrice: 4.20,
          weight: "12 Dozen",
          rating: 4.7,
          reviewCount: 310,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "17",
          name: "Green Bell Pepper",
          description: "Crisp and fresh green bell peppers...",
          price: 1.50,
          weight: "1.00 lbs",
          rating: 4.3,
          reviewCount: 39,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
        const ProductModel(
          id: "18",
          name: "Organic Honey",
          description: "100% pure, raw organic honey...",
          price: 8.50,
          oldPrice: 9.99,
          weight: "250 g",
          rating: 4.8,
          reviewCount: 165,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "19",
          name: "Fresh Watermelon",
          description: "Sweet, juicy, and refreshing watermelon...",
          price: 6.00,
          weight: "5.00 lbs",
          rating: 4.6,
          reviewCount: 115,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0koP0oaKUlZI2icEyKddepFsPLlRV2H-kHE7ZV7vDFws3aZvITvVahDbP&s=10",
          quantity: 1,
        ),
        const ProductModel(
          id: "20",
          name: "Organic Oats",
          description: "Whole grain rolled oats...",
          price: 3.10,
          oldPrice: 3.60,
          weight: "1.00 kg",
          rating: 4.5,
          reviewCount: 92,
          imageUrl:
              "https://static.vecteezy.com/system/resources/previews/055/533/530/non_2x/fresh-red-apples-with-leaves-offering-a-vibrant-touch-of-nature-and-health-for-any-occasion-or-meal-red-apples-isolated-free-png.png",
          quantity: 1,
        ),
      ];

       int startIndex = (page - 1) * documentLimit;
      int endIndex = startIndex + documentLimit;

      List<ProductModel> currentFetchedProducts = [];

      if (startIndex < allMockProducts.length) {
        if (endIndex > allMockProducts.length) {
          endIndex = allMockProducts.length;
        }
        currentFetchedProducts = allMockProducts.sublist(startIndex, endIndex);
      }

      if (currentFetchedProducts.isEmpty) {
        hasMoreData.value = false;
      } else {
        productItem.addAll(
          currentFetchedProducts,
        );

        if (currentFetchedProducts.length < documentLimit) {
          hasMoreData.value = false;
        }
      }
    } catch (e) {
      debugPrint("Error fetching products: $e");
    } finally {
      isLoading.value = false;
      isPageLoading.value = false;
    }
  }

  Future<void> getSliderData() async {
    sliderData.value = [
      {
        "image":
            "https://static.vecteezy.com/system/resources/previews/027/795/317/non_2x/of-flash-sale-poster-or-banner-with-blank-product-podium-scene-flash-sale-banner-template-design-for-social-media-vector.jpg",
      },
      {
        "image":
            "https://img.freepik.com/free-psd/black-friday-super-sale-web-banner-template_120329-3845.jpg?semt=ais_hybrid&w=740&q=80",
      },
      {
        "image":
            "https://img.magnific.com/free-psd/black-friday-super-sale-web-banner-template_120329-3861.jpg?semt=ais_hybrid&w=740&q=80",
      },
      {
        "image":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYE3FjocYwKfAbghbBd95JIWPYdgzfb7139oNl6XYTkLAd-KRsRUJtMwU&s=10",
      },
    ];
  }

  Future<void> getCategoryList() async {
    categoryData.value = [
      CategoryModel(
        id: "1",
        name: "Vegetables",
        imageUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSW_QbL-r89W7AQfkIprqvYk0wrvaKlDEY4zb-Sj97ifTrq-a0gp1lYY8Y&s=10",
        color: const Color(0xFF0A9218),
      ),
      CategoryModel(
        id: "2",
        name: "Fruits",
        imageUrl:
            "https://static.vecteezy.com/system/resources/previews/055/396/081/non_2x/juicy-fruits-healthy-food-icon-isolated-png.png",
        color: const Color(0xFF0A9218),
      ),
      CategoryModel(
        id: "3",
        name: "Beverages",
        imageUrl:
            "https://previews.123rf.com/images/markinv/markinv1312/markinv131200013/24641252-colored-sketch-of-beverages-icon-set-on-white.jpg",
        color: const Color(0xFF0A9218),
      ),
      CategoryModel(
        id: "4",
        name: "Grocery",
        imageUrl:
            "https://static.vecteezy.com/system/resources/previews/068/077/872/non_2x/groceries-in-shopping-cart-icon-with-apple-bread-and-milk-on-white-background-vector.jpg",
        color: const Color(0xFF0A9218),
      ),
      CategoryModel(
        id: "5",
        name: "Edible oil",
        imageUrl:
            "https://static.vecteezy.com/system/resources/thumbnails/024/247/208/small_2x/cooking-oil-icon-in-illustration-vector.jpg",
        color: const Color(0xFF0A9218),
      ),
      CategoryModel(
        id: "6",
        name: "Household",
        imageUrl: "https://cdn-icons-png.flaticon.com/256/3040/3040125.png",
        color: const Color(0xFF0A9218),
      ),
      CategoryModel(
        id: "7",
        name: "Babycare",
        imageUrl:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnK2Kq1zxjt_jKktcPMikqEAK3hPFr9CA-zjz5YJ0XERLn4zDacDYjX9U&s=10",
        color: const Color(0xFF0A9218),
      ),
    ];
  }

  void incrementQuantity(String productId) {
    int index = productItem.indexWhere((product) => product.id == productId);
    if (index != -1) {
      int currentQty = productItem[index].quantity;
      productItem[index] = productItem[index].copyWith(
        quantity: currentQty + 1,
      );
      productItem.refresh();
    }
  }

  void decrementQuantity(String productId) {
    int index = productItem.indexWhere((product) => product.id == productId);
    if (index != -1) {
      int currentQty = productItem[index].quantity;
      if (currentQty > 1) {
        productItem[index] = productItem[index].copyWith(
          quantity: currentQty - 1,
        );
        productItem.refresh();
      }
    }
  }

  void toggleFavorite(String productId) {
    int index = productItem.indexWhere((product) => product.id == productId);
    if (index != -1) {
      bool currentStatus = productItem[index].isFavorite;
      productItem[index] = productItem[index].copyWith(
        isFavorite: !currentStatus,
      );
      productItem.refresh();
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
