import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x/app/modules/product/controller/cart_controller.dart';
import 'package:get_x/app/routes/app_pages.dart';

class CartView extends StatelessWidget {
  final CartController cartCtrl = Get.find<CartController>();
  CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return ListView.builder(
                itemCount: cartCtrl.cartItem.length,
                itemBuilder: (context, index) {
                  final item = cartCtrl.cartItem[index];
                  return ListTile(
                    leading: Text(item.id.toString()),
                    title: Text(item.name),
                    subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle),
                      onPressed: () {
                        cartCtrl.removeFromCart(item);
                        Get.snackbar(
                          'Removed',
                          '${item.name} removed from cart',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    ),
                  );
                },
              );
            }),
          ),
          Obx(() {
            return Text(
              'Total Price: \$${cartCtrl.totalPrice.value.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Get.toNamed(AppRoutes.CHECK_OUT);
            },
            child: const Text('Checkout'),
          ),
        ],
      ),
    );
  }
}
