import 'package:get/get.dart';

class MainController extends GetxController {
  final currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }

  void goToHome() {
    currentIndex.value = 0;
  }

  void goToCart() {
    currentIndex.value = 1;
  }

  void goToOrder() {
    currentIndex.value = 2;
  }

  void goToProfile() {
    currentIndex.value = 3;
  }
}