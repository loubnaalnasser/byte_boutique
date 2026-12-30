import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';
import '../../../../core/utils/text_styles.dart';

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
          height: 95.h, // Rectangle 4231: 335×95
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // النجوم الأربع
              _buildStar(
                left: 310,
                top: 15,
                color: const Color(0xFF8D8D8D),
                opacity: 0.20,
              ),
              _buildStar(
                left: 130,
                top: 4,
                color: const Color(0xFF636363),
                opacity: 0.20,
              ),
              _buildStar(
                left: 158,
                top: 66,
                color: const Color(0xFF8D8D8D),
                opacity: 0.20,
              ),
              _buildStar(
                left: 8,
                top: 60,
                color: const Color(0xFF000000),
                opacity: 0.26,
              ),

              Positioned(
                left: 22.w,
                top: 20.h,
                child: SizedBox(
                  width: 131.w,
                  height: 55.h,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Summer Sale',
                          style: TextStyles.pRegular12.copyWith(
                            color: AppColor.grey700,
                            fontSize: 11.sp,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          '15% OFF',
                          maxLines: 1,
                          style: TextStyles.style(
                            AppColor.purple, // #674DC5
                            36,
                            FontWeight.w900,
                            AppFont.futura,
                            -0.72,
                            1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Positioned(
                left: 176.w, // 196 - 20
                top: 12.h, // 603 - 591
                child: SvgPicture.asset(
                  'assets/icons/new.svg',
                  width: 26.w,
                  height: 26.h,
                ),
              ),

              Positioned(
                left: 191.76.w,
                top: -24.24.h,
                child: Image.asset(
                  'assets/images/png/summer_tshirt.png',
                  width: 99.w,
                  height: 99.h,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStar({
    required double left,
    required double top,
    required Color color,
    required double opacity,
  }) {
    return Positioned(
      left: left.w,
      top: top.h,
      child: Opacity(
        opacity: opacity,
        child: SvgPicture.asset(
          'assets/icons/star.svg',
          width: 15.48.w,
          height: 16.73.h,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
      ),
    );
  }
}
