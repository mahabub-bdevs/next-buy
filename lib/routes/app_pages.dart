import 'package:get/get.dart';
import 'package:next_buy/features/admin_pannel/allproductadd/binding/admin_product_add_binding.dart';
import 'package:next_buy/features/admin_pannel/allproductadd/view/admin_add_product_screen.dart';
import 'package:next_buy/features/auth/singin/binding/sing_in_binding.dart';
import 'package:next_buy/features/auth/singin/view/sing_in_screen.dart';
import 'package:next_buy/features/home/view/product_details_screen.dart';
import 'app_routes.dart';
import '../features/splash/view/splash_screen.dart';
import '../features/splash/binding/splash_binding.dart';
import '../features/onboarding/view/onboarding_screen.dart';
import '../features/onboarding/binding/onboarding_binding.dart';
import '../features/auth/login/view/login_screen.dart';
import '../features/auth/login/binding/login_binding.dart';
import '../features/main/view/main_screen.dart';
import '../features/main/binding/main_binding.dart';
import '../features/home/view/home_screen.dart';
import '../features/home/binding/home_binding.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.singIn,
      page: () => const SingInScreen(),
      binding: SingInBinding(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainScreen(),
      binding: MainBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.productDetailsScreen,
      page: () => const ProductDetailsScreen(),
      binding: HomeBinding(),
    ),

    // Admin panel
    GetPage(
      name: AppRoutes.adminAddProductScreen,
      page: () => const AdminAddProductScreen(),
      binding: AdminProductAddBinding(),
    ),
  ];
}
