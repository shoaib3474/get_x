import 'package:get/get.dart';
import 'package:get_x/app/modules/product/model/product_model.dart';

class CartController extends GetxController {
  var cartItem = <ProductModel>[].obs;
  var totalPrice = 0.0.obs;

  void addToCart(ProductModel product) {
    cartItem.add(product);
    calculateTotalPrice();
  }

  void removeFromCart(ProductModel product) {
    cartItem.remove(product);
    calculateTotalPrice();
  }

  void clearCart() {
    cartItem.clear();
    calculateTotalPrice();
  }

  void calculateTotalPrice() {
    totalPrice.value = cartItem.fold(0, (sum, item) => sum + item.price);
  }
}
