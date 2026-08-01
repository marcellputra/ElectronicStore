import 'package:get/get.dart';

import '../controllers/product_controller.dart';
import '../controllers/product_detail_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(
      () => ProductController(),
      fenix: true,
    );

    Get.lazyPut<ProductDetailController>(
      () => ProductDetailController(),
      fenix: true,
    );
  }
}