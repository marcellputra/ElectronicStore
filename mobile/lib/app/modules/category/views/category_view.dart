import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/category_controller.dart';

class CategoryView extends GetView<CategoryController> {
  const CategoryView({super.key});

  IconData getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case "smartphone":
        return Icons.smartphone;

      case "laptop":
        return Icons.laptop;

      case "tablet":
        return Icons.tablet_android;

      case "smartwatch":
        return Icons.watch;

      case "headphone":
        return Icons.headphones;

      case "earbuds":
        return Icons.headset;

      case "keyboard":
        return Icons.keyboard;

      case "mouse":
        return Icons.mouse;

      case "monitor":
        return Icons.monitor;

      case "printer":
        return Icons.print;

      case "kamera":
        return Icons.camera_alt;

      case "speaker":
        return Icons.speaker;

      case "televisi":
        return Icons.tv;

      case "storage":
        return Icons.storage;

      case "networking":
        return Icons.router;

      case "gaming":
        return Icons.sports_esports;

      case "komponen pc":
        return Icons.memory;

      case "aksesoris":
        return Icons.cable;

      case "smart home":
        return Icons.home;

      case "wearable":
        return Icons.devices_other;

      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "Semua Kategori",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.categories.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada kategori.",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return GridView.builder(
            itemCount: controller.categories.length,

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.2,
            ),

            itemBuilder: (context, index) {
              final category = controller.categories[index];

              return Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: InkWell(
                  borderRadius: BorderRadius.circular(20),

                  onTap: () {
                    // Nanti kita gunakan untuk filter produk berdasarkan kategori
                  },

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Container(
                        width: 65,
                        height: 65,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          shape: BoxShape.circle,
                        ),

                        child: Icon(
                          getCategoryIcon(category.name),
                          color: Colors.blue,
                          size: 30,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        category.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
