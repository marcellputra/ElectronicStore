import 'package:dio/dio.dart';

import '../../core/services/storage_service.dart';
import 'api_service.dart';

class CartService {
  // ==========================
  // Header Authorization
  // ==========================
  Options get _options => Options(
        headers: {
          "Authorization": "Bearer ${StorageService.token}",
        },
      );

  // ==========================
  // GET CART
  // ==========================
  Future<Response> getCart() async {
    return await ApiService.dio.get(
      "/cart",
      options: _options,
    );
  }

  // ==========================
  // ADD TO CART
  // ==========================
  Future<Response> addToCart({
    required int productId,
    int quantity = 1,
  }) async {
    return await ApiService.dio.post(
      "/cart",
      data: {
        "product_id": productId,
        "quantity": quantity,
      },
      options: _options,
    );
  }

  // ==========================
  // UPDATE QUANTITY CART
  // ==========================
  Future<Response> updateCart(
    int cartId,
    int quantity,
  ) async {
    return await ApiService.dio.put(
      "/cart/$cartId",
      data: {
        "quantity": quantity,
      },
      options: _options,
    );
  }

  // ==========================
  // DELETE CART
  // ==========================
  Future<Response> deleteCart(int cartId) async {
    return await ApiService.dio.delete(
      "/cart/$cartId",
      options: _options,
    );
  }
}