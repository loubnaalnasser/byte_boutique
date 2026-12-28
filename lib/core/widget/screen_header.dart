import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_color.dart';
import '../utils/text_styles.dart';
import 'custom_back_button.dart';

/// رأس الشاشة المشترك: رجوع + عنوان + زر اختياري
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 4.h),
      child: Row(
        children: [
          const CustomBackButton(color: AppColor.white),
          Expanded(
            child: Text(title,
                textAlign: TextAlign.center, style: TextStyles.rSemiBold16),
          ),
          action ?? SizedBox(width: 44.r),
        ],
      ),
    );
  }
}
