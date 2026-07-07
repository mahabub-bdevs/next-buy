import 'package:get/get.dart';

import '../controller/admin_product_add_controller.dart';

class AdminProductAddBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<AdminProductAddController>(()=>AdminProductAddController());
  }
}