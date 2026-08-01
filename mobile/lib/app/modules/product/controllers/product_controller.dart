import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../data/models/product_model.dart';
import '../../../data/services/product_service.dart';

class ProductController extends GetxController {
  final ProductService productService = ProductService();

  final allProducts = <ProductModel>[].obs;
  final popularProducts = <ProductModel>[].obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      isLoading.value = true;

      await Future.wait([
        loadAllProducts(),
        loadPopularProducts(),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadAllProducts() async {
    try {
      final dio.Response response =
          await productService.getProducts();

      allProducts.assignAll(
        (response.data["data"] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList(),
      );
    } catch (e) {
      debugPrint("Load All Products Error: $e");
    }
  }

  Future<void> loadPopularProducts() async {
    try {
      final dio.Response response =
          await productService.getBestSellerProducts(10);

      popularProducts.assignAll(
        (response.data["data"] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList(),
      );
    } catch (e) {
      debugPrint("Load Popular Products Error: $e");
    }
  }
}