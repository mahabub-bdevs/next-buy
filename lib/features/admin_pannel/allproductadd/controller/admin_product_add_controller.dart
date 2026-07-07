import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:next_buy/features/admin_pannel/allproductadd/service/admin_add_product_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminProductAddController extends GetxController {
  //Text Controller
  final productNameClt = TextEditingController();
  final productPriceClt = TextEditingController();
  final productDescriptionClt = TextEditingController();
  final productOldPriceClt = TextEditingController();
  final productWidthClt = TextEditingController();
  final productStockCount = TextEditingController();

  final Rx<File?> pickedImage = Rx<File?>(null);
  final ImagePicker _picker = ImagePicker();

  final RxBool isLoading = false.obs;

  //Supa base Service Object
  final AdminAddProductService service = AdminAddProductService(
    Supabase.instance.client,
  );

  Future<void> getProduct() async {
    if (productNameClt.text.isEmpty ||
        productPriceClt.text.isEmpty ||
        productDescriptionClt.text.isEmpty ||
        productWidthClt.text.isEmpty ||
        productStockCount.text.isEmpty) {
      Get.snackbar("Error", "fill your form");
      return;
    }

    try {
      isLoading.value = true;

      String imageUrl = "";
      if (pickedImage.value != null) {
        imageUrl = await uploadProductImage() ?? "";
      }

      final body = {
        "name": productNameClt.text.trim(),
        "price": double.tryParse(productPriceClt.text.trim()) ?? 0,
        "description": productDescriptionClt.text.trim(),
        "oldPrice": double.tryParse(productOldPriceClt.text.trim()) ?? 0,
        "weight": productWidthClt.text.trim(),
        "stockCount": int.tryParse(productStockCount.text.trim()) ?? 0,
        "imageUrl": imageUrl,
        "categoryId":
            productNameClt.text.trim() +
            DateTime.now().toString() +
            productStockCount.text.trim(),
      };

      await service.productService(body);

      Get.snackbar("Success", "Product added successfully");
      _clear();
      Get.back();
    } catch (e) {
      debugPrint("Add product error: ${e.toString()}");
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> uploadProductImage() async {
    if (pickedImage.value == null) return null;
    try {
      final fileName = "${DateTime.now().millisecondsSinceEpoch}.jpg";

      await Supabase.instance.client.storage
          .from('products')
          .upload(
            fileName,
            pickedImage.value!,
            fileOptions: const FileOptions(
              contentType: "image/jpeg",
              upsert: true,
            ),
          );

      final publicUrl = Supabase.instance.client.storage
          .from('products')
          .getPublicUrl(fileName);

      return publicUrl;
    } catch (e) {
      debugPrint("Product image upload error: $e");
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

  void _clear() {
    productNameClt.clear();
    productPriceClt.clear();
    productDescriptionClt.clear();
    productOldPriceClt.clear();
    productWidthClt.clear();
    productStockCount.clear();
    pickedImage.value = null;
  }
}
