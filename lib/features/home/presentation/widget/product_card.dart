import 'package:flutter/material.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';
import '../../../products/data/model/product_model2.dart';

class ProductCardItem extends StatelessWidget {
  final ProductModel2 item;
  final bool isFavorite;
  final int? discountPercent;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onAddToCart;

  const ProductCardItem({
    super.key,
    required this.item,
    required this.isFavorite,
    this.discountPercent,
    required this.onTap,
    required this.onFavoriteTap,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double u = (constraints.maxWidth / 108).clamp(0.8, 1.15);
        final double? discountedPrice = discountPercent != null
            ? item.price * (1 - discountPercent! / 100)
            : null;

        return GestureDetector(
          onTap: onTap,
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(16 * u),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: EdgeInsets.all(12 * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: SizedBox(
                              width: 93 * u,
                              height: 95 * u,
                              child: Image.network(
                                item.image,
                                fit: BoxFit.contain,
                                errorBuilder: (contexzt, error, stackTrace) =>
                                    Image.asset(
                                      'assets/images/png/summer_tshirt.png',
                                      fit: BoxFit.contain,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8 * u),
                      if (discountPercent != null)
                        Text(
                          '$discountPercent% OFF',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColor.purple,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w700,
                            fontSize: 11 * u,
                            height: 1.2,
                          ),
                        )
                      else
                        Text(
                          'BEST SELLER',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColor.primary,
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            fontSize: 12 * u,
                            height: 1.2,
                          ),
                        ),
                      SizedBox(height: 2 * u),
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColor.grey600,
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w400,
                          fontSize: 12 * u,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 6 * u),
                      Padding(
                        padding: EdgeInsets.only(right: 38 * u),
                        child: discountedPrice != null
                            ? Row(
                                children: [
                                  Flexible(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        '\$${discountedPrice.toStringAsFixed(2)}',
                                        maxLines: 1,
                                        style: TextStyle(
                                          color: AppColor.grey900,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13 * u,
                                          height: 1.2,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 4 * u),
                                  Flexible(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        '\$${item.price.toStringAsFixed(2)}',
                                        maxLines: 1,
                                        style: TextStyle(
                                          color: AppColor.grey600,
                                          fontFamily: AppFont.poppins,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 10 * u,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          height: 1.2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '\$${item.price.toStringAsFixed(2)}',
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: AppColor.grey900,
                                    fontFamily: AppFont.poppins,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14 * u,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  left: 12 * u,
                  top: 12 * u,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onFavoriteTap,
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 20 * u,
                      color: isFavorite
                          ? AppColor.productRed
                          : AppColor.grey900,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: GestureDetector(
                    onTap: onAddToCart,
                    child: Container(
                      width: 36 * u,
                      height: 36 * u,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColor.primary,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(14 * u),
                          bottomRight: Radius.circular(16 * u),
                        ),
                      ),
                      child: Icon(
                        Icons.add,
                        color: AppColor.white,
                        size: 20 * u,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
