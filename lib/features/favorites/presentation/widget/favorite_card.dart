import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/custom_like.dart';
import '../../../products/data/model/product_model2.dart';
import '../../../product_details/presentation/widget/product_image.dart';

class FavoriteCard extends StatelessWidget {
  final ProductModel2 item;
  final List<Color> colors;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const FavoriteCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onFavoriteTap,
    this.colors = const [AppColor.productRed, AppColor.productBlue],
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                    child: Center(child: ProductImage(url: item.image)),
                  ),
                  SizedBox(height: 8.h),
                  Text('BEST SELLER', style: TextStyles.pMedium12),
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.rMedium14,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '\$${item.price.toStringAsFixed(2)}',
                          maxLines: 1,
                          style: TextStyles.pMedium14,
                        ),
                      ),
                      for (final color in colors) ...[
                        SizedBox(width: 6.w),
                        CircleAvatar(radius: 7.r, backgroundColor: color),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: 8.w,
              top: 8.h,
              child: CircleAvatar(
                radius: 14.r,
                backgroundColor: AppColor.grey50,
                child: CustomLike(
                  isLiked: true,
                  size: 16,
                  activeColor: AppColor.productRed,
                  onTap: onFavoriteTap,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
