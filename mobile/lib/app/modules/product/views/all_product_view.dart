// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../controllers/product_controller.dart';
// import '../../home/widgets/product_card.dart';

// class AllProductView extends GetView<ProductController> {
//   const AllProductView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,

//       appBar: AppBar(
//         title: const Text(
//           "Semua Produk",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(20),

//         child: Obx(
//           () => GridView.builder(
//             itemCount: controller.allProducts.length,

//             gridDelegate:
//                 const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               crossAxisSpacing: 15,
//               mainAxisSpacing: 15,
//               childAspectRatio: .62,
//             ),

//             itemBuilder: (_, index) {
//               final item = controller.allProducts[index];

//               return ProductCard(
//                 image: item["image"],
//                 name: item["name"],
//                 price: item["price"],
//                 rating: item["rating"],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }