import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/product_controller.dart';
import '../../home/widgets/product_card.dart';

class PopularProductView extends GetView<ProductController> {
  const PopularProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "Produk Terlaris",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Obx(() {
          if (controller.popularProducts.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return GridView.builder(
            itemCount: controller.popularProducts.length,

            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: .62,
            ),

            itemBuilder: (context, index) {
              final product = controller.popularProducts[index];

              return ProductCard(
                product: product,
              );
            },
          );
        }),
      ),
    );
  }
}