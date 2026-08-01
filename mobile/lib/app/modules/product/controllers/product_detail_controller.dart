import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../data/models/product_model.dart';
import '../../../data/services/cart_service.dart';
import '../../../data/services/product_service.dart';
import '../../cart/controllers/cart_controller.dart';

class ProductDetailController extends GetxController {
  final ProductService productService = ProductService();
  final CartService _cartService = CartService();

  final product = Rxn<ProductModel>();

  final isLoading = false.obs;
  final isAddingToCart = false.obs;

  @override
  void onInit() {
    super.onInit();

    final int id = Get.arguments;

    loadProduct(id);
  }

  Future<void> loadProduct(int id) async {
    try {
      isLoading.value = true;

      dio.Response response =
          await productService.getProductDetail(id);

      product.value =
          ProductModel.fromJson(response.data["data"]);
    } catch (e) {
      debugPrint("Product Detail Error : $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ===============================
  // POST /cart
  // ===============================
  Future<void> addToCart() async {
    if (product.value == null) return;

    try {
      isAddingToCart.value = true;

      final response = await _cartService.addToCart(
        productId: product.value!.id,
        quantity: 1,
      );

      if (response.data != null && response.data["success"] == true) {
        Get.snackbar(
          "Berhasil",
          response.data["message"] ?? "Produk berhasil ditambahkan ke keranjang.",
          snackPosition: SnackPosition.BOTTOM,
        );

        if (Get.isRegistered<CartController>()) {
          Get.find<CartController>().loadCart();
        }
      }
    } catch (e) {
      debugPrint("Error addToCart: $e");
      Get.snackbar(
        "Gagal",
        "Gagal menambahkan produk ke keranjang",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isAddingToCart.value = false;
    }
  }
}