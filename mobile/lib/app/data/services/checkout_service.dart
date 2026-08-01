import 'package:dio/dio.dart';

import 'api_service.dart';
import '../../core/services/storage_service.dart';

class CheckoutService {
  Options get _options => Options(
        headers: {
          "Authorization": "Bearer ${StorageService.token}",
        },
      );

  Future<Response> checkout(
    int addressId,
    String paymentMethod, {
    int? buyNowProductId,
    int? buyNowQuantity,
  }) async {
    final data = <String, dynamic>{
      "address_id": addressId,
      "payment_method": paymentMethod,
    };

    if (buyNowProductId != null) {
      data["buy_now_product_id"] = buyNowProductId;
      data["buy_now_quantity"] = buyNowQuantity ?? 1;
    }

    return await ApiService.dio.post(
      "/checkout",
      data: data,
      options: _options,
    );
  }
}
