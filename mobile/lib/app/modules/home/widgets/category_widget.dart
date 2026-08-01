import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/category_icon.dart';
import '../../../routes/app_routes.dart';
import '../controllers/home_controller.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Kategori",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            TextButton(
              onPressed: () {
                Get.toNamed(AppRoutes.category);
              },
              child: const Text(
                "Lihat Semua",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        Obx(() {
          if (controller.categories.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.categories.length > 8
                ? 8
                : controller.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.8,
            ),
            itemBuilder: (context, index) {
              final category = controller.categories[index];

              return Column(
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

                  const SizedBox(height: 8),

                  Text(
                    category.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            },
          );
        }),
      ],
    );
  }
}
