import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/services/storage_service.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/services/category_service.dart';
import '../../../data/services/product_service.dart';

class HomeController extends GetxController {
  // ==========================
  // SERVICE
  // ==========================
  final CategoryService categoryService = CategoryService();
  final ProductService productService = ProductService();

  // ==========================
  // USER
  // ==========================
  final userName = "".obs;

  // ==========================
  // BOTTOM NAVIGATION
  // ==========================
  final currentIndex = 0.obs;

  // ==========================
  // DATA
  // ==========================
  final categories = <CategoryModel>[].obs;
  final bestSellerProducts = <ProductModel>[].obs;
  final allProducts = <ProductModel>[].obs;

  // ==========================
  // LOADING
  // ==========================
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUser();
    loadHomeData();
  }

  // ==========================
  // USER
  // ==========================
  void loadUser() {
    userName.value = StorageService.userName;
  }

  // ==========================
  // BOTTOM NAVIGATION
  // ==========================
  void changeBottomNav(int index) {
    currentIndex.value = index;
  }

  // ==========================
  // LOAD SEMUA DATA HOME
  // ==========================
  Future<void> loadHomeData() async {
    try {
      isLoading.value = true;

      await Future.wait([
        loadCategories(),
        loadBestSellerProducts(),
        loadAllProducts(),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================
  // LOAD KATEGORI
  // ==========================
  Future<void> loadCategories() async {
    try {
      final dio.Response response =
          await categoryService.getCategories();

      categories.assignAll(
        (response.data["data"] as List)
            .map((e) => CategoryModel.fromJson(e))
            .toList(),
      );
    } catch (e) {
      debugPrint("Load Categories Error: $e");
    }
  }

  // ==========================
  // LOAD PRODUK TERLARIS
  // ==========================
  Future<void> loadBestSellerProducts() async {
    try {
      final dio.Response response =
          await productService.getBestSellerProducts(10);

      bestSellerProducts.assignAll(
        (response.data["data"] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList(),
      );
    } catch (e) {
      debugPrint("Load Best Seller Error: $e");
    }
  }

  // ==========================
  // LOAD SEMUA PRODUK
  // ==========================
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
      debugPrint("Load Products Error: $e");
    }
  }
}