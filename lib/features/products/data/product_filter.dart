import 'model/product_model2.dart';

List<ProductModel2> filterProductsByCategory(
  List<ProductModel2> products,
  String uiCategory,
) {
  final cat = uiCategory.trim().toLowerCase();

  if (cat == 'man') {
    return products
        .where((p) => p.category.toLowerCase().startsWith('men'))
        .toList();
  }

  if (cat == 'woman') {
    return products
        .where((p) => p.category.toLowerCase().startsWith('women'))
        .toList();
  }

  if (cat == 'child') {
    return products.where((p) {
      final c = p.category.toLowerCase();
      return c.startsWith('child') || c.contains('kid');
    }).toList();
  }

  return products;
}
