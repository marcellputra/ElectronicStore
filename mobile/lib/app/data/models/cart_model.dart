class CartModel {
  final int id;
  final int productId;
  final String productName;
  final double price;
  final String image;
  final int quantity;
  final double subtotal;

  CartModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.image,
    required this.quantity,
    required this.subtotal,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json["id"],
      productId: json["product_id"],
      productName: json["product_name"],
      price: double.parse(json["price"].toString()),
      image: json["image"],
      quantity: json["quantity"],
      subtotal: double.parse(json["subtotal"].toString()),
    );
  }
}