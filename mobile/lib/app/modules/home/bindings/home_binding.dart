import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../../product/controllers/product_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());

    Get.lazyPut<ProductController>(
      () => ProductController(),
    );
  }
}