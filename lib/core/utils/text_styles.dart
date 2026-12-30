import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_color.dart';
import 'app_font.dart';

class TextStyles {
  // Raleway الخط الافتراضي
  static TextStyle get rMedium13 =>
      style(AppColor.grey900, 13, FontWeight.w500);
  static TextStyle get rMedium14 =>
      style(AppColor.grey900, 14, FontWeight.w500);
  static TextStyle get rMedium16 =>
      style(AppColor.grey900, 16, FontWeight.w500);
  static TextStyle get rSemiBold14 =>
      style(AppColor.white, 14, FontWeight.w600);
  static TextStyle get rSemiBold16 =>
      style(AppColor.grey900, 16, FontWeight.w600);
  static TextStyle get rSemiBold18 =>
      style(AppColor.grey900, 18, FontWeight.w600);
  static TextStyle get rSemiBold20 =>
      style(AppColor.grey900, 20, FontWeight.w600);
  static TextStyle get rBold32 => style(AppColor.grey900, 32, FontWeight.w700);
  static TextStyle get rBold34 => style(AppColor.grey100, 34, FontWeight.w700);

  static TextStyle get pRegular12 =>
      style(AppColor.grey900, 12, FontWeight.w400, AppFont.poppins);
  static TextStyle get pRegular16 =>
      style(AppColor.grey600, 16, FontWeight.w400, AppFont.poppins);
  static TextStyle get pMedium12 =>
      style(AppColor.primary, 12, FontWeight.w500, AppFont.poppins);
  static TextStyle get pMedium14 =>
      style(AppColor.grey900, 14, FontWeight.w500, AppFont.poppins);
  static TextStyle get pMedium16 =>
      style(AppColor.grey900, 16, FontWeight.w500, AppFont.poppins);

  static TextStyle style(
    Color color,
    double size,
    FontWeight weight, [
    String font = AppFont.raleway,
    double? letterSpacing,
    double? height,
  ]) => TextStyle(
    color: color,
    //fontSize: size.sp,
    fontSize: size.sp.clamp(size * 0.9, size * 1.15),
    fontWeight: weight,
    fontFamily: font,
    letterSpacing: letterSpacing,
    height: height, // line-height: height: 20 / 14,  ارتفاع السطر ÷ حجم الخط
  );
}
