import 'package:get/get.dart';

import '../controllers/checkout_controller.dart';
import '../../order/controllers/order_controller.dart';

class CheckoutBinding extends Bindings {
  @override
  void dependencies() {
    // Daftarkan OrderController jika belum ada
    if (!Get.isRegistered<OrderController>()) {
      Get.put(OrderController(), permanent: true);
    }

    Get.lazyPut<CheckoutController>(
      () => CheckoutController(),
    );
  }
}