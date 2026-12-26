import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_color.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({
    super.key,
    this.onPressed,
    this.color = AppColor.grey50,
    this.iconColor = AppColor.grey900,
    this.size = 44,
    this.iconSize = 14,
  });

  final VoidCallback? onPressed;
  final Color color;
  final Color iconColor;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      onPressed: onPressed ?? () => Navigator.maybePop(context),
      padding: EdgeInsets.zero,
      style: IconButton.styleFrom(
        backgroundColor: color,
        foregroundColor: iconColor,
        fixedSize: Size.square(size.r),
        minimumSize: Size.square(size.r),
      ),
      icon: Icon(Icons.arrow_back_ios_new_rounded, size: iconSize.r),
    );
  }
}
