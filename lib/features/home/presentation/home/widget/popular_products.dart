import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/text_styles.dart';

class ProductItemMock {
  final int id;
  final String name;
  final double price;
  final String imageUrl;
  final bool isFavorite;

  const ProductItemMock({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

class PopularProducts extends StatelessWidget {
  final List<ProductItemMock> products;
  final ValueChanged<ProductItemMock>? onProductTap;
  final ValueChanged<ProductItemMock>? onFavoriteTap;
  final ValueChanged<ProductItemMock>? onAddToCart;

  const PopularProducts({
    super.key,
    required this.products,
    this.onProductTap,
    this.onFavoriteTap,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 195.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: products.length,
        separatorBuilder: (_, __) => SizedBox(width: 15.w),
        itemBuilder: (context, index) {
          final product = products[index];
          return _ProductCardPlaceholder(
            item: product,
            onTap: () => onProductTap?.call(product),
            onFavoriteTap: () => onFavoriteTap?.call(product),
            onAddToCart: () => onAddToCart?.call(product),
          );
        },
      ),
    );
  }
}

class _ProductCardPlaceholder extends StatelessWidget {
  final ProductItemMock item;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onAddToCart;

  const _ProductCardPlaceholder({
    required this.item,
    required this.onTap,
    required this.onFavoriteTap,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160.w,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(10.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Icon(
                      item.isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 18.r,
                      color: item.isFavorite
                          ? AppColor.productRed
                          : AppColor.grey900,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Image.network(
                        item.imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.checkroom,
                          size: 64.r,
                          color: AppColor.grey500,
                        ),
                      ),
                    ),
                  ),
                  Text('BEST SELLER', style: TextStyles.pMedium12),
                  SizedBox(height: 2.h),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.pRegular16.copyWith(
                      fontSize: 13.sp,
                      color: AppColor.grey600,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '\$${item.price.toStringAsFixed(2)}',
                    style: TextStyles.pMedium14.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.grey900,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: onAddToCart,
                child: Container(
                  width: 36.w,
                  height: 36.h,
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
