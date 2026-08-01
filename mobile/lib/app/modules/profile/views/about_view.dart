import 'package:flutter/material.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tentang Aplikasi"),
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              Icons.shopping_bag,
              size: 80,
              color: Colors.blue,
            ),
            SizedBox(height: 20),
            Text(
              "Electronic Store",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text("Versi 1.0.0"),
            SizedBox(height: 20),
            Text(
              "Electronic Store adalah aplikasi yang digunakan untuk membeli berbagai produk elektronik dengan mudah, cepat, dan aman.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}