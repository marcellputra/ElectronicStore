import 'package:dio/dio.dart';

import '../../core/api/api.dart';
import '../../core/services/storage_service.dart';

class AddressService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: Api.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {"Accept": "application/json"},
    ),
  );

  Future<Response> createAddress({
    required String recipientName,
    required String phone,
    required String address,
    required double latitude,
    required double longitude,
  }) async {
    final token = StorageService.token;

    return await dio.post(
      "/addresses",

      options: Options(headers: {"Authorization": "Bearer $token"}),

      data: {
        "recipient_name": recipientName,
        "phone": phone,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
      },
    );
  }

  Future<Response> getAddresses() async {
    final token = StorageService.token;

    return await dio.get(
      "/addresses",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  Future<Response> updateAddress({
    required int id,
    required String recipientName,
    required String phone,
    required String address,
    required double latitude,
    required double longitude,
  }) async {
    final token = StorageService.token;

    return await dio.put(
      "/addresses/$id",
      options: Options(headers: {"Authorization": "Bearer $token"}),
      data: {
        "recipient_name": recipientName,
        "phone": phone,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
      },
    );
  }

  Future<Response> deleteAddress(int id) async {
    final token = StorageService.token;

    return await dio.delete(
      "/addresses/$id",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }
}
