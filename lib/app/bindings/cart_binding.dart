import 'package:get/get.dart';
import 'package:get_x/app/modules/product/controller/cart_controller.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CartController());
  }
}
