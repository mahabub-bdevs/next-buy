import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:next_buy/features/auth/singin/service/sing_in_service.dart';
import 'package:next_buy/routes/app_routes.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SingInController extends GetxController {
  final fastNameClt = TextEditingController();
  final lastNameClt = TextEditingController();
  final emailClt = TextEditingController();
  final passwordClt = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  final SingInService _singInService = SingInService(Supabase.instance.client);
  final RxBool isLoading = false.obs;
  final RxBool singOutLoading = false.obs;
  final Rx<File?> pickedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();
  final isObscure = true.obs;
  void onToggleObscure() => isObscure.toggle();

  Future<void> getSingIn() async {
    if (!globalKey.currentState!.validate()) {
      return;
    }
    try {
      isLoading.value = true;

      debugPrint("---- SIGNUP START ----");

      final AuthResponse authResponse = await _singInService.singInService(
        passwordClt.text.trim(),
        emailClt.text.trim(),
        fastNameClt.text.trim(),
        lastNameClt.text.trim(),
        "",
      );

      debugPrint("Signup success, user id: ${authResponse.user?.id}");

      if (authResponse.user != null) {
        String imageUrl = "";
        if (pickedImage.value != null) {
          imageUrl = await uploadImageToSupabase() ?? "";
          debugPrint("Uploaded image URL: $imageUrl");
        } else {
          debugPrint("No image picked, skipping upload.");
        }

        if (imageUrl.isNotEmpty) {
          await Supabase.instance.client.auth.updateUser(
            UserAttributes(data: {"image": imageUrl}),
          );
          debugPrint("User metadata updated with image URL.");
        }

        Get.snackbar(
          "Successfully",
          "Your Account Has been Successfully",
          snackPosition: SnackPosition.BOTTOM,
        );
        debugPrint(authResponse.user!.toJson().toString());
        _clear();
        Get.toNamed(AppRoutes.login);
      }
    } catch (e) {
      debugPrint("SIGNUP ERROR: ${e.toString()}");
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> uploadImageToSupabase() async {
    if (pickedImage.value == null) {
      debugPrint("uploadImageToSupabase: pickedImage is null, returning null");
      return null;
    }
    try {
      final fileName = "${DateTime.now().millisecondsSinceEpoch}.jpg";
      debugPrint("Uploading file: $fileName");

      final uploadPath = await Supabase.instance.client.storage
          .from('avatars')
          .upload(
            fileName,
            pickedImage.value!,
            fileOptions: const FileOptions(
              contentType: "image/jpeg",
              upsert: true,
            ),
          );

      debugPrint("Upload success, path: $uploadPath");

      final publicUrl = Supabase.instance.client.storage
          .from('avatars')
          .getPublicUrl(fileName);

      debugPrint("Public URL generated: $publicUrl");

      return publicUrl;
    } catch (e) {
      debugPrint("UPLOAD ERROR: ${e.toString()}");
      return null;
    }
  }

  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (image != null) {
        pickedImage.value = File(image.path);
        debugPrint("Image picked: ${image.path}");
      } else {
        debugPrint("Image pick cancelled by user");
      }
    } catch (e) {
      debugPrint("Image pick error: $e");
    }
  }

  Future<void> getSingOut() async {
    try {
      singOutLoading.value = true;
      _singInService.singOut();
      Get.snackbar(
        "Success",
        "Your Login Successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.toNamed(AppRoutes.onboarding);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      singOutLoading.value = false;
    }
  }

  void _clear() {
    fastNameClt.clear();
    lastNameClt.clear();
    emailClt.clear();
    passwordClt.clear();
    pickedImage.value = null;
  }
}
