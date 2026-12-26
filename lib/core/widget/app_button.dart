import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_color.dart';
import '../utils/text_styles.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = AppColor.primary,
    this.textColor = AppColor.white,
    this.isLoading = false,
    this.icon,
    this.width = double.infinity,
    this.height = 50,
    this.radius = 13,
    this.textStyle,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color color;
  final Color textColor;
  final bool isLoading;
  final Widget? icon;
  final double width;
  final double height;
  final double radius;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width == double.infinity ? width : width.w,
      height: height.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.r),
          ),
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 20.r,
                child: const CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[icon!, SizedBox(width: 14.w)],
                  Flexible(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      style: (textStyle ?? TextStyles.rSemiBold14)
                          .copyWith(color: textColor),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
