import '../../products/data/model/product_model.dart';

class CartItem {
  CartItem(this.product, {this.quantity = 1});

  final ProductModel product;
  int quantity;

  double get total => product.price * quantity;
}
