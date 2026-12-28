import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_color.dart';
import '../../../core/widget/app_button.dart';


class GoogleAuthButton extends StatelessWidget {
  const GoogleAuthButton(
      {super.key, required this.text, required this.onPressed});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      color: AppColor.grey50,
      textColor: AppColor.grey800,
      icon: Image.asset('assets/icons/google.png', width: 22.r, height: 22.r),
    );
  }
}
