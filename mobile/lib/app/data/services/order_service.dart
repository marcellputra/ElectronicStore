import 'package:dio/dio.dart';

import 'api_service.dart';
import '../../core/services/storage_service.dart';

class OrderService {
  Options get _options => Options(
        headers: {
          "Authorization": "Bearer ${StorageService.token}",
        },
      );

  // ==========================
  // LIST ORDER
  // GET /orders
  // ==========================
  Future<Response> getOrders() async {
    return await ApiService.dio.get(
      "/orders",
      options: _options,
    );
  }

  // ==========================
  // DETAIL ORDER
  // GET /orders/{id}
  // ==========================
  Future<Response> getOrderDetail(int id) async {
    return await ApiService.dio.get(
      "/orders/$id",
      options: _options,
    );
  }
}