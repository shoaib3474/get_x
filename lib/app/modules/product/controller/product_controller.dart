import 'package:get/get.dart';
import 'package:get_x/app/modules/product/model/product_model.dart';

class ProductController extends GetxController {
  var products = <ProductModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    products.addAll([
      ProductModel(id: 1, name: "Laptop", price: 50000.0),
      ProductModel(id: 2, name: "Mobile", price: 30000.0),
      ProductModel(id: 3, name: "Tablet", price: 20000.0),
      ProductModel(id: 4, name: "TV", price: 40000.0),
    ]);
  }
}
