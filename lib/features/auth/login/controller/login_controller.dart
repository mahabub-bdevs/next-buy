import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next_buy/features/auth/login/service/login_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final rememberMe = false.obs;
  final isObscure = true.obs;

  void onToggleObscure() => isObscure.toggle();
  void onToggleRemember(bool? value) => rememberMe.value = value ?? false;

  final LoginService _logInService = LoginService(Supabase.instance.client);

  Future<void> login() async {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      _showSnackbar(AppStrings.loginError.tr, AppStrings.fillFields.tr);
      return;
    }
    if (rememberMe.value == false) {
      _showSnackbar("Warning", "Please check 'Remember me' to continue.");
      return;
    }
    isLoading.value = true;

    try {
      final AuthResponse response = await _logInService.loginService(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      if (response.user != null) {
        _showSuccessSnackbar("Success", "Login Successfully");
        debugPrint("Successfully");
        _clear();
        Get.toNamed(AppRoutes.main);
      }
    } catch (e) {
      _showSnackbar(AppStrings.error.tr, e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void _showSnackbar(String title, String message) {
    AppSnackbar.error(
      title: title,
      message: message,
      position: SnackbarPosition.bottom,
    );
  }

  void _showSuccessSnackbar(String title, String message) {
    AppSnackbar.success(
      title: title,
      message: message,
      position: SnackbarPosition.bottom,
    );
  }

  void _clear() {
    emailController.clear();
    passwordController.clear();
  }
}
