import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

import '../../../data/models/category_model.dart';
import '../../../data/services/category_service.dart';

class CategoryController extends GetxController {
  final CategoryService categoryService = CategoryService();

  final categories = <CategoryModel>[].obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      isLoading.value = true;

      dio.Response response =
          await categoryService.getCategories();

      categories.assignAll(
        (response.data["data"] as List)
            .map((e) => CategoryModel.fromJson(e))
            .toList(),
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal memuat kategori",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}