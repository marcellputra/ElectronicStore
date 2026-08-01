import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/checkout_controller.dart';
import '../../../routes/app_routes.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "Checkout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Obx(() {
        final cartItems = controller.checkoutItems;

        if (cartItems.isEmpty) {
          return const Center(
            child: Text(
              "Keranjang kosong",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ====================================
              // ALAMAT PENGIRIMAN
              // ====================================
              const Text(
                "Alamat Pengiriman",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Obx(
                () => Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.location_on, color: Colors.blue),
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

                      const SizedBox(height: 15),

                      if (controller.addressController.hasAddress) ...[
                        Text(
                          controller.addressController.recipient.value,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(controller.addressController.phone.value),

                        const SizedBox(height: 8),

                        Text(controller.addressController.address.value),
                      ] else ...[
                        const Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.location_off_outlined,
                                size: 45,
                                color: Colors.grey,
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Belum ada alamat pengiriman",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if (controller.addressController.hasAddress) {
                              controller.addressController.loadCurrentAddress();
                            }

                            Get.toNamed(AppRoutes.address);
                          },
                          icon: Icon(
                            controller.addressController.hasAddress
                                ? Icons.edit_location_alt
                                : Icons.add_location_alt,
                          ),
                          label: Text(
                            controller.addressController.hasAddress
                                ? "Ubah Alamat"
                                : "Tambah Alamat",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ====================================
              // PRODUK
              // ====================================
              const Text(
                "Produk yang Dibeli",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              ...List.generate(cartItems.length, (index) {
                final item = cartItems[index];

                final int quantity = item["quantity"] ?? 1;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Row(
                    children: [
                      // GAMBAR
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),

                        child: Image.network(
                          item["image"] ?? "",

                          width: 75,
                          height: 75,

                          fit: BoxFit.cover,

                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 75,
                              height: 75,

                              color: Colors.grey.shade200,

                              child: const Icon(
                                Icons.image_not_supported_outlined,
                                color: Colors.grey,
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(width: 12),

                      // INFORMASI PRODUK
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              item["name"] ?? "",

                              maxLines: 2,

                              overflow: TextOverflow.ellipsis,

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              controller.formatRupiah(
                                controller.parsePrice(item["price"]),
                              ),
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "Jumlah: $quantity",

                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 15),

              // ====================================
              // METODE PEMBAYARAN
              // ====================================
              const Text(
                "Metode Pembayaran",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(8),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Column(
                  children: [
                    Obx(
                      () => RadioListTile<String>(
                        value: "COD",

                        groupValue: controller.selectedPayment.value,

                        onChanged: (value) {
                          controller.selectPayment(value!);
                        },

                        title: const Text("Bayar di Tempat (COD)"),

                        subtitle: const Text("Bayar saat pesanan diterima"),

                        secondary: const Icon(Icons.local_shipping_outlined),
                      ),
                    ),

                    Obx(
                      () => RadioListTile<String>(
                        value: "Transfer Bank",

                        groupValue: controller.selectedPayment.value,

                        onChanged: (value) {
                          controller.selectPayment(value!);
                        },

                        title: const Text("Transfer Bank"),

                        subtitle: const Text("Transfer melalui rekening bank"),

                        secondary: const Icon(Icons.account_balance_outlined),
                      ),
                    ),

                    Obx(
                      () => RadioListTile<String>(
                        value: "E-Wallet",

                        groupValue: controller.selectedPayment.value,

                        onChanged: (value) {
                          controller.selectPayment(value!);
                        },

                        title: const Text("E-Wallet"),

                        subtitle: const Text(
                          "Pembayaran melalui dompet digital",
                        ),

                        secondary: const Icon(
                          Icons.account_balance_wallet_outlined,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ====================================
              // RINGKASAN PEMBAYARAN
              // ====================================
              const Text(
                "Ringkasan Pembayaran",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        const Text("Jumlah Produk"),

                        Text("${controller.totalItems} item"),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total Harga Produk"),
                        Text(
                          controller.formatRupiah(controller.totalPrice),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Biaya Pengiriman"),
                        Text(
                          controller.formatRupiah(controller.shippingCost),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Pajak (PPN 11%)"),
                        Text(
                          controller.formatRupiah(controller.tax),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const Divider(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total Pembayaran",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          controller.formatRupiah(controller.grandTotal),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ====================================
              // TOMBOL BUAT PESANAN
              // ====================================
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: controller.createOrder,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  child: const Text(
                    "Buat Pesanan",

                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }
}
