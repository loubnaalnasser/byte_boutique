/// https://fakestoreapi.com/products
class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rate,
    required this.ratingCount,
  });

  final int id;
  final String title, description, category, image;
  final double price, rate;
  final int ratingCount;

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as int,
    title: json['title'] as String,
    price: (json['price'] as num).toDouble(),
    description: json['description'] as String,
    category: json['category'] as String,
    image: json['image'] as String,
    rate: (json['rating']?['rate'] as num? ?? 0).toDouble(),
    ratingCount: json['rating']?['count'] as int? ?? 0,
  );
}
