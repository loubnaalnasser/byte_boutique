import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../home/presentation/widget/popular_products.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';

class SearchResults extends StatelessWidget {
  final List<ProductModel> products;
  final ValueChanged<ProductModel>? onProductTap;
  final ValueChanged<ProductModel>? onAddToCart;

  const SearchResults({
    super.key,
    required this.products,
    this.onProductTap,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        child: Center(
          child: Text(
            'No results found',
            style: TextStyles.rMedium14.copyWith(color: AppColor.grey500),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: products.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        final item = products[index];
        return GestureDetector(
          onTap: () => onProductTap?.call(item),
          child: Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Row(
              children: [
                Image.network(
                  item.imageUrl,
                  width: 60.w,
                  height: 60.h,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    'assets/images/png/summer_tshirt.png',
                    width: 60.w,
                    height: 60.h,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.rMedium14,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        '\$${item.price.toStringAsFixed(2)}',
                        style: TextStyles.pMedium14,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => onAddToCart?.call(item),
                  icon: const Icon(Icons.add, color: AppColor.primary),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
