import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/main_controller.dart';

import '../../home/views/home_view.dart';
import '../../cart/views/cart_view.dart';
import '../../order/views/order_view.dart';
import '../../profile/views/profile_view.dart';

class MainView extends GetView<MainController> {

  const MainView({super.key});

  @override
  Widget build(BuildContext context) {

    final pages = [

      const HomeView(),

      const CartView(),

      const OrderView(),

      const ProfileView(),

    ];

    return Obx(

      () => Scaffold(

        body: IndexedStack(

          index: controller.currentIndex.value,

          children: pages,

        ),

        bottomNavigationBar: BottomNavigationBar(

          currentIndex: controller.currentIndex.value,

          onTap: controller.changePage,

          type: BottomNavigationBarType.fixed,

          selectedItemColor: Colors.blue,

          unselectedItemColor: Colors.grey,

          items: const [

            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Keranjang",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: "Pesanan",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profil",
            ),

          ],

        ),

      ),

    );

  }

}