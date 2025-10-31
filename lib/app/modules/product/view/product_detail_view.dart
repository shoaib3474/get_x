import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x/app/modules/product/controller/cart_controller.dart';
import 'package:get_x/app/modules/product/model/product_model.dart';

class ProductDetailView extends StatelessWidget {
  final CartController cartController = Get.find<CartController>();

  ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel product = Get.arguments;

    return Scaffold(
      appBar: AppBar(title: const Text('Product Detail View')),
      body: Center(
        child: Column(
          children: [
            Text('Product ID: ${product.id}'),
            Text(product.name),
            Text('\$${product.price.toStringAsFixed(2)}'),
            IconButton(
              icon: const Icon(Icons.add_circle),
              onPressed: () {
                cartController.addToCart(product);
                Get.snackbar(
                  'Added',
                  '${product.name} added to cart',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
