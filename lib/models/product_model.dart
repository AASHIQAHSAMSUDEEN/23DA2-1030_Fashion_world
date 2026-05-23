class ProductModel {
  final String id;
  final String name;
  final int price;
  final String image;
  final String type;
  final String category;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.type,
    required this.category,
  });

  factory ProductModel.fromMap(String id, Map<String, dynamic> map) {
    return ProductModel(
      id: id,
      name: map["name"] ?? "",
      price: map["price"] ?? 0,
      image: map["image"] ?? "",
      type: map["type"] ?? "",
      category: map["category"] ?? "",
    );
  }
}
