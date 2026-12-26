import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_font.dart';
import '../../../../../core/utils/text_styles.dart';

class NewArrivalsBanner extends StatelessWidget {
  final VoidCallback? onTap;

  const NewArrivalsBanner({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 335.w,
          height: 95.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Summer Sale',
                    style: TextStyles.pRegular12.copyWith(
                      color: AppColor.grey700,
                      fontSize: 11.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '15% OFF',
                    style: TextStyles.style(
                      AppColor.purple,
                      36,
                      FontWeight.w900,
                      AppFont.futura,
                      -0.72,
                      1.02,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Transform.rotate(
                angle: -0.25,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'NEW!',
                      style: TextStyles.pMedium12.copyWith(
                        color: AppColor.grey900,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      size: 14.r,
                      color: AppColor.grey900,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Icon(Icons.checkroom, size: 64.r, color: AppColor.grey900),
            ],
          ),
        ),
      ),
    );
  }
}
