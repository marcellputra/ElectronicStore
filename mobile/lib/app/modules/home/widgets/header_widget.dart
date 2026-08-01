import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class HeaderWidget extends StatelessWidget {
  final String userName;

  const HeaderWidget({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Halo 👋",
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),

              const SizedBox(height: 4),

              Text(
                userName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        GestureDetector(
          onTap: () {
            // pindah ke halaman profil
            Get.toNamed(AppRoutes.profile);
          },
          child: CircleAvatar(
            radius: 24,
            backgroundColor: Colors.blue.shade100,
            child: const Icon(Icons.person, color: Colors.blue, size: 28),
          ),
        ),
      ],
    );
  }
}
