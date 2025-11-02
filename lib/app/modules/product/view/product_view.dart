import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x/app/modules/product/controller/cart_controller.dart';
import 'package:get_x/app/modules/product/controller/product_controller.dart';
import 'package:get_x/app/routes/app_pages.dart';

class ProductView extends StatelessWidget {
  final ProductController productController = Get.find<ProductController>();
  final CartController cartController = Get.find<CartController>();

  ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product View'),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.CART);
            },
            icon: const Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Obx(() {
        return ListView.builder(
          itemCount: productController.products.length,
          itemBuilder: (context, index) {
            final product = productController.products[index];
            return ListTile(
              leading: Text(product.id.toString()),
              title: Text(product.name),
              subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
              onTap: () {
                Get.toNamed(AppRoutes.PRODUCT_DETAIL, arguments: product);
              },
              trailing: IconButton(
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
            );
          },
        );
      }),
    );
  }
}
