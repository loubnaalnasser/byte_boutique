import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import 'product_image.dart';

/// السعر والصورة الكبيرة والقوس. السهمين منظر فقط.
class ProductShowcase extends StatelessWidget {
  final double price;
  final String imageUrl;

  const ProductShowcase({
    super.key,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 9.h,
            child: SvgPicture.asset(
              'assets/icons/details_arc.svg',
              width: 352.w,
              height: 68.w,
            ),
          ),
          Positioned(
            top: 0,
            width: 240.w,
            height: 255.h,
            child: ProductImage(url: imageUrl),
          ),
          Positioned(
            left: 20.w,
            top: 0,
            child: Text(
              '\$${price.toStringAsFixed(2)}',
              style: TextStyles.pMedium16.copyWith(
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            width: 39.w,
            height: 18.h,
            decoration: BoxDecoration(
              color: AppColor.grey600,
              borderRadius: BorderRadius.circular(9.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.chevron_left, size: 15.r, color: AppColor.white),
                Icon(Icons.chevron_right, size: 15.r, color: AppColor.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
