import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:project1/core/utils/app_color.dart';

class BagIconBotton extends StatelessWidget {
  const BagIconBotton({
    super.key,
    required this.onCartTap,
    required this.hasNotificationDot,
  });

  final VoidCallback? onCartTap;
  final bool hasNotificationDot;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onCartTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: const BoxDecoration(
              color: AppColor.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              'assets/icons/bag.svg',
              width: 22.r,
              height: 22.r,
            ),
          ),
          if (hasNotificationDot)
            Positioned(
              top: 2.h,
              right: 3.w,
              child: Container(
                width: 8.r,
                height: 8.r,
                decoration: const BoxDecoration(
                  color: AppColor.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
