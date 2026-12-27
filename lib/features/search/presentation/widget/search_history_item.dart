import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';

class SearchHistoryItem extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const SearchHistoryItem({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        height: 22.h,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/icons/time.svg',
              width: 18.r,
              height: 18.r,
              colorFilter: const ColorFilter.mode(
                AppColor.grey700,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 16.w),
            Text(text, style: TextStyles.rMedium14.copyWith(height: 1.14)),
          ],
        ),
      ),
    );
  }
}
