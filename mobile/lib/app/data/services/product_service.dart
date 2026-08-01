import 'package:dio/dio.dart';

import '../../core/api/api.dart';

class ProductService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: Api.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        "Accept": "application/json",
      },
    ),
  );

  /// Semua produk
  Future<Response> getProducts() async {
    return await dio.get("/products");
  }

  /// Produk berdasarkan kategori
  Future<Response> getProductsByCategory(int categoryId) async {
    return await dio.get(
      "/products",
      queryParameters: {
        "category_id": categoryId,
      },
    );
  }

  /// Produk terlaris
  Future<Response> getBestSellerProducts(int limit) async {
    return await dio.get(
      "/products",
      queryParameters: {
        "best_seller": limit,
      },
    );
  }

  /// Detail produk
  Future<Response> getProductDetail(int id) async {
    return await dio.get("/products/$id");
  }

  /// Search produk
  Future<Response> searchProducts(String keyword) async {
    return await dio.get(
      "/products/search",
      queryParameters: {
        "q": keyword,
      },
    );
  }
}