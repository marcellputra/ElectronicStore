import 'dart:io';

import 'package:dio/dio.dart';

import '../api/api.dart';

class AuthService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: Api.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {"Accept": "application/json"},
    ),
  );

  // ==========================
  // LOGIN
  // ==========================

  Future<Response> login(String email, String password) async {
    return await dio.post(
      "/login",
      data: {"email": email, "password": password},
    );
  }

  // ==========================
  // REGISTER
  // ==========================

  Future<Response> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return await dio.post(
      "/register",
      data: {"name": name, "email": email, "password": password},
    );
  }

  // ==========================
  // GOOGLE LOGIN
  // ==========================

  Future<Response> googleLogin({
    required String name,
    required String email,
    required String googleId,
  }) async {
    return await dio.post(
      "/google-login",
      data: {"name": name, "email": email, "google_id": googleId},
    );
  }

  // ==========================
  // GET PROFILE
  // ==========================

  Future<Response> getProfile(String token) async {
    return await dio.get(
      "/profile",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  // ==========================
  // UPDATE PROFILE
  // ==========================

  Future<Response> updateProfile({
    required String token,
    required String name,
    required String phone,
  }) async {
    return await dio.put(
      "/profile",
      data: {"name": name, "phone": phone},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  // ==========================
  // UPLOAD FOTO PROFIL
  // ==========================

  Future<Response> uploadPhoto({
    required String token,
    required File image,
  }) async {
    final formData = FormData.fromMap({
      "photo": await MultipartFile.fromFile(
        image.path,
        filename: image.path.split("/").last,
      ),
    });

    return await dio.post(
      "/profile/photo",
      data: formData,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  // ==========================
  // DELETE FOTO PROFIL
  // ==========================

  Future<Response> deletePhoto({required String token}) async {
    return await dio.delete(
      "/profile/photo",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  // ==========================
  // CHANGE PASSWORD
  // ==========================

  Future<Response> changePassword({
    required String token,
    required String oldPassword,
    required String newPassword,
  }) async {
    return await dio.put(
      "/change-password",
      data: {"old_password": oldPassword, "new_password": newPassword},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }
}
