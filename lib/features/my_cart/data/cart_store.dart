import 'package:flutter/foundation.dart';

import '../../products/data/model/product_model2.dart';
import 'model/cart_item_model.dart';

/// السلة بالذاكرة، وبتفضى لما يتسكر التطبيق.
class CartStore {
  static final items = ValueNotifier<List<CartItemModel>>([]);

  static void add(ProductModel2 product) {
    final exists = items.value.any((e) => e.product.id == product.id);
    if (exists) {
      changeQuantity(product.id, 1);
    } else {
      items.value = [...items.value, CartItemModel(product: product)];
    }
  }

  static void changeQuantity(int id, int delta) {
    items.value = [
      for (final item in items.value)
        item.product.id == id && item.quantity + delta >= 1
            ? item.copyWith(quantity: item.quantity + delta)
            : item,
    ];
  }

  static void clear() {
    items.value = [];
  }

  static void remove(int id) {
    items.value = items.value.where((e) => e.product.id != id).toList();
  }
}
