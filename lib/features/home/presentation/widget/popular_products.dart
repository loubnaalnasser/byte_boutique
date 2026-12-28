import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../product_details/data/model/product.dart';

export '../../../product_details/data/model/product.dart';

class PopularProducts extends StatelessWidget {
  final List<ProductModel> products;
  final Set<int> favoriteIds;
  final ValueChanged<ProductModel>? onProductTap;
  final ValueChanged<ProductModel>? onFavoriteTap;
  final ValueChanged<ProductModel>? onAddToCart;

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
    return SizedBox(
      height: 199.h, // Frame 251 = 199px
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: products.length,
        separatorBuilder: (_, __) => SizedBox(width: 20.w), // Gap 20
        itemBuilder: (context, index) {
          final product = products[index];
          return _ProductCard(
            item: product,
            isFavorite: favoriteIds.contains(product.id),
            onTap: () => onProductTap?.call(product),
            onFavoriteTap: () => onFavoriteTap?.call(product),
            onAddToCart: () => onAddToCart?.call(product),
          );
        },
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductModel item;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onAddToCart;

  const _ProductCard({
    required this.item,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 157.w,
        height: 199.h,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: SizedBox(
                          width: 93.w, // image 2: 93×95
                          height: 95.h,
                          child: Image.network(
                            item.imageUrl,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.asset(
                                  'assets/images/png/summer_tshirt.png',
                                  fit: BoxFit.contain,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  if (item.isBestSeller)
                    Text(
                      'BEST SELLER',
                      style: TextStyles.pMedium12.copyWith(height: 1.2),
                    ),
                  SizedBox(height: 2.h),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.pRegular16.copyWith(
                      fontSize: 13.sp,
                      color: AppColor.grey600,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '\$${item.price.toStringAsFixed(2)}',
                    style: TextStyles.pMedium14.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.grey900,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              left: 12.w,
              top: 12.h,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onFavoriteTap,
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  size: 20.r,
                  color: isFavorite ? AppColor.productRed : AppColor.grey900,
                ),
              ),
            ),

            // زر + الأخضر بالزاوية السفلية اليمنى
            Positioned(
              right: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: onAddToCart,
                child: Container(
                  width: 36.w,
                  height: 36.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColor.primary,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.r),
                      bottomRight: Radius.circular(16.r),
                    ),
                  ),
                  child: Icon(Icons.add, color: AppColor.white, size: 20.r),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
