class ProductModel {
  final int id;
  final int categoryId;
  final String categoryName;
  final String name;
  final String description;
  final double price;
  final int stock;
  final String image;
  final double rating;
  final int sold;
  final bool isActive;

  ProductModel({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.image,
    required this.rating,
    required this.sold,
    required this.isActive,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"] ?? 0,
      categoryId: json["category_id"] ?? 0,
      categoryName: json["category_name"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      price: (json["price"] as num?)?.toDouble() ?? 0.0,
      stock: json["stock"] ?? 0,
      image: json["image"] ?? "",
      rating: (json["rating"] as num?)?.toDouble() ?? 0.0,
      sold: json["sold"] ?? 0,
      isActive: json["is_active"] ?? true,
    );
  }
}
