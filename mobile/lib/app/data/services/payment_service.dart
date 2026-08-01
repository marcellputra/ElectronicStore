import 'dart:io';

import 'package:dio/dio.dart';

import 'api_service.dart';
import '../../core/services/storage_service.dart';

class PaymentService {
  Options get _options => Options(
        headers: {
          "Authorization": "Bearer ${StorageService.token}",
        },
      );

  // ==========================
  // UPLOAD PAYMENT
  // POST /payment
  // ==========================
  Future<Response> uploadPayment({
    required int orderId,
    required File imageFile,
    String paymentMethod = "Transfer Bank",
  }) async {
    final formData = FormData.fromMap({
      "order_id": orderId,
      "payment_method": paymentMethod,
      "proof_image": await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.path.split(Platform.pathSeparator).last,
      ),
    });

    return await ApiService.dio.post(
      "/payment",
      data: formData,
      options: Options(
        headers: {
          "Authorization": "Bearer ${StorageService.token}",
        },
      ),
    );
  }

  // ==========================
  // GET PAYMENT DETAIL
  // GET /payment/<order_id>
  // ==========================
  Future<Response> getPayment(int orderId) async {
    return await ApiService.dio.get(
      "/payment/$orderId",
      options: _options,
    );
  }
}
