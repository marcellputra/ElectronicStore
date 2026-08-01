import 'package:dio/dio.dart';

import '../../core/api/api.dart';

class CategoryService {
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

  Future getCategories() async {
    return await dio.get("/categories");
  }
}