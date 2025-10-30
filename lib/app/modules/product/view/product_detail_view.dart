import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x/app/modules/product/model/product_model.dart';

class ProductDetailView extends StatelessWidget {
  final ProductModel product = Get.arguments;

  ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Detail View')),
      body: Center(
        child: Column(
          children: [
            Text('Product ID: ${product.id}'),
            Text(product.name),
            Text('\$${product.price.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }
}
