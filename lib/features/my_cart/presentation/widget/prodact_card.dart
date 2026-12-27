import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/utils/app_color.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../core/widget/custom_like.dart'; // تأكد من مسار الملف

class FavoriteProductCard extends StatelessWidget {
  //final ProductModel item;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final List<Color>? options;

  const FavoriteProductCard({
    super.key,
    //required this.item,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
    this.options,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 158.w,
        height: 217.h,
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
                          width: 96.w,
                          height: 98.h,
                          child: Image.network(
                            '',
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
                  if (/*item.isBestSeller*/ true)
                    Text(
                      'BEST SELLER',
                      style: TextStyles.pMedium12.copyWith(height: 1.2),
                    ),
                  SizedBox(height: 2.h),
                  Text(
                    'item.name',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.rMedium16.copyWith(
                      fontSize: 13.sp,
                      color: AppColor.grey600,
                      height: 1.2,
                    ),
                  ),
                  if (options != null && options!.isNotEmpty) ...[
                    SizedBox(height: 6.h),
                    Row(
                      children: options!.map((color) {
                        return Container(
                          width: 12.r,
                          height: 12.r,
                          margin: EdgeInsets.only(right: 6.w),
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColor.grey200,
                              width: 1.w,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                  SizedBox(height: 4.h),
                  Text(
                    //'\$${item.price.toStringAsFixed(2)}',
                    "999\$",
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
              child: CustomLike(
                isLiked: isFavorite,
                onTap: onFavoriteTap,
                size: 20.r,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
