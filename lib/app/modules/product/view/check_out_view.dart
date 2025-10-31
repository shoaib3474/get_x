import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x/app/routes/app_pages.dart';

class CheckOutView extends StatelessWidget {
  const CheckOutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Check Out')),
      body: Column(
        children: [
          const Center(child: Text('This is the Check Out View')),
          ElevatedButton(
            onPressed: () {
              Get.offAllNamed(AppRoutes.PRODUCT);
            },
            child: const Text('Go Back'),
          ),
        ],
      ),
    );
  }
}
