import 'package:get/get.dart';
import 'package:next_buy/features/auth/singin/controller/sing_in_controller.dart';

class SingInBinding extends Bindings{
  @override
  void dependencies() {

    Get.lazyPut<SingInController>(()=>SingInController());
  }
}