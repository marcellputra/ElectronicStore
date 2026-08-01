class OrderModel {
  final int id;
  final String invoice;
  final String status;
  final double total;

  OrderModel({
    required this.id,
    required this.invoice,
    required this.status,
    required this.total,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json["order_id"] ?? json["id"],
      invoice: json["invoice"],
      status: json["status"],
      total: double.parse(json["total"].toString()),
    );
  }
}