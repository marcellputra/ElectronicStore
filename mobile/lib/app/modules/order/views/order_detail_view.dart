import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/order_detail_controller.dart';
import '../../../utils/currency_formatter.dart';
import '../../../core/api/api.dart';
import '../../cart/controllers/cart_controller.dart';

class OrderDetailView extends GetView<OrderDetailController> {
  const OrderDetailView({super.key});

  // Format URL gambar bukti pembayaran
  static String formatPaymentImageUrl(String? raw) {
    if (raw == null || raw.trim().isEmpty) return "";
    final String base = Api.baseUrl.endsWith("/")
        ? Api.baseUrl.substring(0, Api.baseUrl.length - 1)
        : Api.baseUrl;
    final String path = raw.startsWith("/") ? raw : "/uploads/payments/$raw";
    return "$base$path";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Detail Pesanan"), centerTitle: true),
      body: Obx(() {
        if (controller.orderController.isLoadingDetail.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final order = controller.orderController.orderDetail.value;

        if (order == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Gagal memuat detail pesanan"),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => controller.loadOrderDetail(),
                  child: const Text("Coba Lagi"),
                ),
              ],
            ),
          );
        }

        final String invoice = order["invoice"]?.toString() ?? "-";
        final String status = order["status"]?.toString() ?? "Belum Bayar";
        final String date = order["created_at"]?.toString() ?? "-";
        final String recipient = order["recipient_name"]?.toString() ?? "-";
        final String phone = order["phone"]?.toString() ?? "-";
        final String address = order["address"]?.toString() ?? "-";

        final dynamic rawTotal = order["total"];
        final double totalHargaProduk = rawTotal is num
            ? rawTotal.toDouble()
            : double.tryParse(rawTotal?.toString() ?? "0") ?? 0;
        final double biayaPengiriman = 15000;
        final double pajak = totalHargaProduk * 0.11;
        final double totalPembayaran = totalHargaProduk + biayaPengiriman + pajak;

        final List items = order["items"] ?? [];
        final Map<String, dynamic>? payment = order["payment"];

        final dynamic lat = order["latitude"];
        final dynamic lng = order["longitude"];
        final String latitudeStr =
            lat != null ? lat.toString() : "Belum tersedia";
        final String longitudeStr =
            lng != null ? lng.toString() : "Belum tersedia";

        final bool isBelumBayar = status == "Belum Bayar";

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// STATUS
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: statusColor(status).withOpacity(0.15),
                  child: Icon(
                    Icons.local_shipping,
                    color: statusColor(status),
                  ),
                ),
                title: const Text(
                  "Status Pesanan",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  status,
                  style: TextStyle(
                    color: statusColor(status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// INFO PESANAN
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Informasi Pesanan",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    buildRow("Invoice", invoice),
                    const SizedBox(height: 8),
                    buildRow("Tanggal", date),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// ALAMAT
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.red),
                        SizedBox(width: 8),
                        Text(
                          "Alamat Pengiriman",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    const SizedBox(height: 8),
                    Text(
                      recipient,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(phone),
                    const SizedBox(height: 8),
                    Text(address),
                    const SizedBox(height: 8),
                    Text(
                      "Lat: $latitudeStr, Lng: $longitudeStr",
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// DAFTAR PRODUK
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Daftar Produk",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    ...items.map((item) {
                      final double itemPrice =
                          (item["price"] as num?)?.toDouble() ?? 0;
                      final int quantity =
                          (item["quantity"] as num?)?.toInt() ?? 1;
                      final double subtotal =
                          (item["subtotal"] as num?)?.toDouble() ??
                              (itemPrice * quantity);

                      return Padding(
                        padding:
                            const EdgeInsets.only(bottom: 15, top: 8),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                CartController.formatImageUrl(
                                    (item["image"] ??
                                            item["product_image"])
                                        ?.toString()),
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
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    (item["name"] ??
                                                item["product_name"])
                                            ?.toString() ??
                                        "-",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    CurrencyFormatter.format(itemPrice),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Jumlah : $quantity",
                                    style: const TextStyle(
                                        color: Colors.grey),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Subtotal : ${CurrencyFormatter.format(subtotal)}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// RINCIAN PEMBAYARAN
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Rincian Pembayaran",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    const SizedBox(height: 8),
                    if (payment != null) ...[
                      buildRow(
                        "Metode Pembayaran",
                        payment["payment_method"]?.toString() ?? "-",
                      ),
                      const SizedBox(height: 8),
                      buildRow(
                        "Tanggal Pembayaran",
                        payment["payment_date"]?.toString() ?? "-",
                      ),
                      const SizedBox(height: 8),
                      buildRow(
                        "Status Pembayaran",
                        payment["status"]?.toString() ?? "-",
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 8),

                      // BUKTI TRANSFER
                      const Text(
                        "Bukti Transfer",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          formatPaymentImageUrl(
                              payment["proof_image"]?.toString()),
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            return Container(
                              width: double.infinity,
                              height: 120,
                              color: Colors.grey.shade200,
                              child: const Center(
                                child: Icon(Icons.image, size: 48),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    const Divider(height: 30),
                    buildRow(
                      "Total Harga Produk",
                      CurrencyFormatter.format(totalHargaProduk),
                    ),
                    const SizedBox(height: 8),
                    buildRow(
                      "Biaya Pengiriman",
                      CurrencyFormatter.format(biayaPengiriman),
                    ),
                    const SizedBox(height: 8),
                    buildRow(
                      "Pajak (PPN 11%)",
                      CurrencyFormatter.format(pajak),
                    ),
                    const Divider(height: 30),
                    buildRow(
                      "Total Pembayaran",
                      CurrencyFormatter.format(totalPembayaran),
                      bold: true,
                    ),
                  ],
                ),
              ),
            ),

            /// UPLOAD BUKTI TRANSFER (Hanya jika status Belum Bayar)
            if (isBelumBayar) ...[
              const SizedBox(height: 15),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Upload Pembayaran",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const Divider(),
                      const SizedBox(height: 8),
                      const Text(
                        "Belum ada bukti pembayaran",
                        style: TextStyle(color: Colors.red),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              _onUploadPressed(context),
                          icon: const Icon(Icons.upload_file),
                          label: const Text("Upload Bukti Transfer"),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 30),
          ],
        );
      }),
    );
  }

  // ==========================
  // TOMBOL UPLOAD DITEKAN
  // Buka gallery → munculkan dialog preview
  // ==========================
  Future<void> _onUploadPressed(BuildContext context) async {
    // 1. Buka gallery langsung
    await controller.pickImageFromGallery();

    // 2. Jika gambar dipilih, tampilkan dialog konfirmasi
    if (controller.selectedImage.value != null) {
      if (context.mounted) {
        _showConfirmDialog(context);
      }
    }
  }

  void _showConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Obx(() {
        final image = controller.selectedImage.value;
        final isUploading = controller.isUploading.value;

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text("Konfirmasi Upload"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (image != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.file(
                    image,
                    width: 280,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 12),
              const Text("Apakah Anda yakin ingin mengupload bukti ini?"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isUploading
                  ? null
                  : () {
                      controller.selectedImage.value = null;
                      Get.back();
                    },
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: isUploading
                  ? null
                  : () => controller.uploadPayment(context),
              child: isUploading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text("Upload"),
            ),
          ],
        );
      }),
    );
  }

  static Widget buildRow(String title, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              fontSize: bold ? 17 : 15,
            ),
          ),
        ),
      ],
    );
  }

  static Color statusColor(String status) {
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
}
