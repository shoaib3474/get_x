import 'package:get/get.dart';
import 'package:get_x/app/modules/product/view/cart_view.dart';
import 'package:get_x/app/modules/product/view/check_out_view.dart';
import 'package:get_x/app/modules/product/view/product_detail_view.dart';
import 'package:get_x/app/modules/product/view/product_view.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.PRODUCT, page: () => ProductView()),
    GetPage(name: AppRoutes.PRODUCT_DETAIL, page: () => ProductDetailView()),
    GetPage(name: AppRoutes.CART, page: () => CartView()),
    GetPage(name: AppRoutes.CHECK_OUT, page: () => CheckOutView()),
  ];
}
