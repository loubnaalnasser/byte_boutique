class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String imageUrl;
  final double ratingRate;
  final int ratingCount;
  final bool isBestSeller;

  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    this.description = '',
    this.category = '',
    required this.imageUrl,
    this.ratingRate = 0,
    this.ratingCount = 0,
    this.isBestSeller = true,
  });

  String get name => title;

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: (json['id'] as num).toInt(),
        title: (json['title'] ?? json['name'] ?? '') as String,
        price: ((json['price'] ?? 0) as num).toDouble(),
        description: (json['description'] ?? '') as String,
        category: (json['category'] ?? '') as String,
        imageUrl: (json['image'] ?? json['imageUrl'] ?? '') as String,
        ratingRate: ((json['rating']?['rate'] ?? 0) as num).toDouble(),
        ratingCount: ((json['rating']?['count'] ?? 0) as num).toInt(),
        isBestSeller: (json['isBestSeller'] ?? true) as bool,
      );
}