import 'package:flutter/foundation.dart';

import '../../products/data/model/product_model.dart';
import '../model/cart_item.dart';

/// السلة (محفوظة طول ما التطبيق مفتوح)
class CartService {
  static const delivery = 60.20;
  static final items = ValueNotifier<List<CartItem>>([]);

  static void add(ProductModel product) {
    final i = items.value.indexWhere((e) => e.product.id == product.id);
    if (i == -1) {
      items.value = [...items.value, CartItem(product)];
    } else {
      changeQuantity(items.value[i], 1);
    }
  }

  static void changeQuantity(CartItem item, int by) {
    if (item.quantity + by < 1) return; // ما بتنزل عن 1
    item.quantity += by;
    items.value = [...items.value]; // لتتحدث الشاشة
  }

  static void remove(CartItem item) =>
      items.value = items.value.where((e) => e != item).toList();

  static double get subtotal =>
      items.value.fold(0, (sum, e) => sum + e.total);
}
