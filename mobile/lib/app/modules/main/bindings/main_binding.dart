import 'package:get/get.dart';

import '../controllers/main_controller.dart';

import '../../home/controllers/home_controller.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../product/controllers/product_controller.dart';
import '../../address/controllers/address_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../order/controllers/order_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    // Main Controller
    Get.put<MainController>(
      MainController(),
      permanent: true,
    );

    // Home
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );

    // Product
    Get.put<ProductController>(
      ProductController(),
      permanent: true,
    );

    // Cart
    Get.put<CartController>(
      CartController(),
      permanent: true,
    );

    // Address
    Get.put<AddressController>(
      AddressController(),
      permanent: true,
    );

    // Profile
    Get.put<ProfileController>(
      ProfileController(),
      permanent: true,
    );

    // Order
    Get.put<OrderController>(
      OrderController(),
      permanent: true,
    );
  }
}