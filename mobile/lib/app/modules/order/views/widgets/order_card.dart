import 'package:flutter/material.dart';

import '../../../../utils/currency_formatter.dart';
import '../../../cart/controllers/cart_controller.dart';

class OrderCard extends StatelessWidget {
  final Map<String, dynamic> order;
  final VoidCallback? onDetail;

  const OrderCard({
    super.key,
    required this.order,
    this.onDetail,
  });

  Color statusColor(String status) {
    switch (status) {
      case "Belum Bayar":
        return Colors.red;
      case "Menunggu Verifikasi":
        return Colors.orange;
      case "Dikemas":
        return Colors.amber;
      case "Dikirim":
        return Colors.blue;
      case "Selesai":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List items = order["items"] ?? [];
    if (items.isEmpty) return const SizedBox();

    final firstItem = items.first;
    final status = order["status"] ?? "Belum Bayar";
    
    final dynamic rawTotal = order["total"];
    final double total = rawTotal is num ? rawTotal.toDouble() : 
                  double.tryParse(rawTotal?.toString() ?? "0") ?? 0;

    // Safety for image url
    final String rawImage = (firstItem["image"] ?? firstItem["product_image"])?.toString() ?? "";
    final String imageUrl = CartController.formatImageUrl(rawImage);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            /// HEADER
            Row(
              children: [
                const Icon(Icons.storefront, color: Colors.blue, size: 18),
                const SizedBox(width: 5),
                const Text(
                  "Electronic Store",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  status,
                  style: TextStyle(
                    color: statusColor(status),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Divider(height: 25),

            /// PRODUK
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    imageUrl,
                    width: 75,
                    height: 75,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) {
                      return Container(
                        width: 75,
                        height: 75,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.image),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (firstItem["name"] ?? firstItem["product_name"])?.toString() ?? "-",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        CurrencyFormatter.format(
                          (firstItem["price"] as num?)?.toDouble() ?? 0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "x${firstItem["quantity"] ?? 1}",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            if (items.length > 1)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "+ ${items.length - 1} produk lainnya",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              ),

            const Divider(height: 25),

            /// TOTAL
            Align(
              alignment: Alignment.centerRight,
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black),
                  children: [
                    const TextSpan(text: "Total Pesanan : "),
                    TextSpan(
                      text: CurrencyFormatter.format(total),
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// BUTTON
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: onDetail,
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text("Detail"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
