import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../controllers/product_detail_controller.dart';
import '../../../utils/currency_formatter.dart';

class ProductDetailView extends GetView<ProductDetailController> {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Detail Produk"), centerTitle: true),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.product.value == null) {
          return const Center(child: Text("Produk tidak ditemukan"));
        }

        final product = controller.product.value!;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================
              // GAMBAR
              // =========================
              Container(
                width: double.infinity,
                height: 350,
                color: Colors.white,
                child: Image.network(
                  product.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) {
                    return const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 80,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),

              // =========================
              // INFORMASI
              // =========================
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),

                        const SizedBox(width: 5),

                        Text(
                          product.rating.toString(),
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),

                        const SizedBox(width: 5),

                        Text(
                          "(${product.sold} terjual)",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Text(
                      CurrencyFormatter.format(product.price),
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 26,
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Deskripsi Produk",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      product.description,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "Stok : ${product.stock}",
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),

      bottomNavigationBar: Obx(() {
        if (controller.product.value == null) {
          return const SizedBox();
        }

        final product = controller.product.value!;

        return Container(
          height: 80,
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: InkWell(
                  onTap: () {
                    Get.snackbar("Chat", "Fitur chat akan segera tersedia");
                  },
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.chat_bubble_outline),
                      SizedBox(height: 4),
                      Text("Chat"),
                    ],
                  ),
                ),
              ),

              Expanded(
                flex: 2,
                child: InkWell(
                  onTap: () {
                    controller.addToCart();
                  },
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart_outlined),
                      SizedBox(height: 4),
                      Text("Keranjang"),
                    ],
                  ),
                ),
              ),

              Expanded(
                flex: 4,
                child: SizedBox(
                  height: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    onPressed: () {
                      Get.toNamed(
                        AppRoutes.checkout,
                        arguments: {"product": product, "quantity": 1},
                      );
                    },
                    child: const Text(
                      "Beli Sekarang",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
