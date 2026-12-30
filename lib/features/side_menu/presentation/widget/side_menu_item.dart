import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';

class SideMenuItem extends StatelessWidget {
  const SideMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.showArrow = true,
  });
  final String icon, title;
  final VoidCallback onTap;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 53.h,
        child: Row(
          children: [
            SizedBox(width: 7.w),
            Image.asset('assets/icons/ic_$icon.png', width: 26.r),

            SizedBox(width: 22),
            Expanded(
              child: Text(
                title,
                style: TextStyles.rMedium16.copyWith(
                  color: AppColor.white,
                  fontSize: (MediaQuery.sizeOf(context).width * 0.015).clamp(
                    16.0,
                    22.0,
                  ),
                ),
              ),
            ),
            if (showArrow) ...[
              Icon(Icons.chevron_right, color: AppColor.white, size: 24.r),
              SizedBox(width: 22.w),
            ],
          ],
        ),
      ),
    );
  }
}
