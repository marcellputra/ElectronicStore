import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../widgets/header_widget.dart';
import '../widgets/search_widget.dart';
import '../widgets/banner_widget.dart';
import '../widgets/category_widget.dart';
import '../widgets/popular_product_widget.dart';
import '../widgets/all_product_widget.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderWidget(userName: controller.userName.value),

                  const SizedBox(height: 25),

                  const SearchWidget(),

                  const SizedBox(height: 25),

                  const BannerWidget(),

                  const SizedBox(height: 30),

                  const CategoryWidget(),

                  const SizedBox(height: 20),

                  const PopularProductWidget(),

                  const SizedBox(height: 30),

                  // const SizedBox(height: 30),

                  const AllProductWidget(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
