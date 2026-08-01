import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../controllers/order_controller.dart';
import 'widgets/order_card.dart';

class OrderView extends GetView<OrderController> {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "Pesanan Saya",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Obx(() {
        if (controller.isLoading.value && controller.orders.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (controller.orders.isEmpty) {
          return const Center(child: Text("Belum ada pesanan"));
        }

        return Column(
          children: [
            // STATUS
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),

              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: controller.statuses.map((status) {
                    final selected = controller.selectedStatus.value == status;

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),

                      child: ChoiceChip(
                        showCheckmark: false,

                        selectedColor: Colors.blue,

                        backgroundColor: Colors.grey.shade200,

                        labelStyle: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),

                        label: Text(status),

                        selected: selected,

                        onSelected: (_) {
                          controller.changeStatus(status);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  controller.refreshOrders();
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.filteredOrders.length,

                  itemBuilder: (context, index) {
                    final order = controller.filteredOrders[index];

                    return OrderCard(
                      order: order,
                      onDetail: () {
                        Get.toNamed(
                          AppRoutes.orderDetail,
                          arguments: order["id"],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
