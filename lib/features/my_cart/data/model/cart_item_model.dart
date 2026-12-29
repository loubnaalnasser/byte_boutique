import '../../../products/data/model/product_model2.dart';

class CartItemModel {
  final ProductModel2 product;
  final int quantity;

  const CartItemModel({required this.product, this.quantity = 1});

  double get total => product.price * quantity;

  CartItemModel copyWith({int? quantity}) => CartItemModel(
        product: product,
        quantity: quantity ?? this.quantity,
      );

  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
        product: ProductModel2.fromJson(json['product']),
        quantity: ((json['quantity'] ?? 1) as num).toInt(),
      );
}
