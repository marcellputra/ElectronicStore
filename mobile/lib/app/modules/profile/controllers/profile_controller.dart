import 'package:get/get.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../main/controllers/main_controller.dart';

class ProfileController extends GetxController {
  final AuthService authService = AuthService();

  final userName = "".obs;
  final userEmail = "".obs;
  final userPhone = "".obs;
  final userPhoto = "".obs;

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  // ==========================
  // LOAD PROFILE
  // ==========================

  Future<void> loadProfile() async {
    try {
      isLoading.value = true;

      final response = await authService.getProfile(
        StorageService.token!,
      );

      final user = response.data["user"];

      userName.value = user["name"] ?? "";
      userEmail.value = user["email"] ?? "";
      userPhone.value = user["phone"] ?? "";
      userPhoto.value = user["photo"] ?? "";

      StorageService.saveUserName(userName.value);
      StorageService.saveUserEmail(userEmail.value);
      StorageService.saveUserPhone(userPhone.value);
      StorageService.saveUserPhoto(userPhoto.value);
      
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================
  // LOGOUT
  // ==========================

  void logout() {
    StorageService.clearUserData();

    // Bersihkan data keranjang agar tidak bocor ke sesi akun lain
    if (Get.isRegistered<CartController>()) {
      Get.find<CartController>().cartItems.clear();
    }
    
    // Kembalikan tab ke Home
    if (Get.isRegistered<MainController>()) {
      Get.find<MainController>().goToHome();
    }

    Get.offAllNamed(AppRoutes.login);
  }
}