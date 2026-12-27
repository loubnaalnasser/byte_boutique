import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/core/widget/bag_icon_botton.dart';
import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/text_styles.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onCartTap;
  final bool hasNotificationDot;

  const HomeHeader({
    super.key,
    this.onMenuTap,
    this.onCartTap,
    this.hasNotificationDot = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: SizedBox(
        height: 52.h,
        child: Row(
          children: [
            GestureDetector(
              onTap: onMenuTap,
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 32.w,
                height: 32.h,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24.w,
                      height: 2.2.h,
                      decoration: BoxDecoration(
                        color: AppColor.grey900,
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Container(
                      width: 14.w,
                      height: 2.2.h,
                      decoration: BoxDecoration(
                        color: AppColor.blue,
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: 4.w, bottom: 14.h),
                      child: Icon(
                        Icons.auto_awesome,
                        size: 14.r,
                        color: AppColor.grey900,
                      ),
                    ),
                    Text('Explore', style: TextStyles.rBold32),
                  ],
                ),
              ),
            ),
            BagIconBotton(onCartTap: onCartTap, hasNotificationDot: hasNotificationDot),
          ],
        ),
      ),
    );
  }
}

