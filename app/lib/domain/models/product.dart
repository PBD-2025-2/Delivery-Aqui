class Product {
  final int id;
  final int storeId;
  final int categoryId;
  final String name;
  final String? description;
  final String? photo;
  final double salePrice;
  final double costPrice;
  // final bool isAvailable;

  Product({
    required this.id,
    required this.storeId,
    required this.categoryId,
    required this.name,
    this.description,
    this.photo,
    required this.salePrice,
    required this.costPrice,
    // required this.isAvailable,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      storeId: json['storeId'],
      categoryId: json['categoryId'],
      name: json['name'],
      description: json['description'],
      photo: json['photo'],
      salePrice: (json['salePrice'] as num).toDouble(),
      costPrice: (json['costPrice'] as num).toDouble(),
      // isAvailable: json['isAvailable'],
    );
  }
}