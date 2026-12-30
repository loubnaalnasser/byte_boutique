import 'package:flutter/material.dart';

import '../../../products/data/model/product_model2.dart';
import 'product_card.dart';

class PopularProducts extends StatelessWidget {
  final List<ProductModel2> products;
  final Set<int> favoriteIds;
  final ValueChanged<ProductModel2>? onProductTap;
  final ValueChanged<ProductModel2>? onFavoriteTap;
  final ValueChanged<ProductModel2>? onAddToCart;

  const PopularProducts({
    super.key,
    required this.products,
    this.favoriteIds = const {},
    this.onProductTap,
    this.onFavoriteTap,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double w = constraints.maxWidth;
        final double u = (w > 430 ? 430 : w) / 375.0;
        const double horizontalPadding = 20.0;
        final double spacing = 20.0 * u;

        final double cardW = w > 600
            ? 200.0
            : (w - (horizontalPadding * 2) - spacing) / 2;
        final double cardH = 199.0 * u;

        return SizedBox(
          height: cardH,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
            itemCount: products.length,
            separatorBuilder: (_, __) => SizedBox(width: spacing),
            itemBuilder: (context, index) {
              final product = products[index];
              return SizedBox(
                width: cardW,
                height: cardH,
                child: ProductCardItem(
                  item: product,
                  isFavorite: favoriteIds.contains(product.id),
                  onTap: () => onProductTap?.call(product),
                  onFavoriteTap: () => onFavoriteTap?.call(product),
                  onAddToCart: () => onAddToCart?.call(product),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
