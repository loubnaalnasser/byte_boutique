import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/utils/app_color.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter(
      {super.key,
      required this.question,
      required this.action,
      this.questionColor = AppColor.grey700,
      this.actionColor = AppColor.grey800,
      required this.onTap});

  final Color questionColor;
  final Color actionColor;
  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleSmall;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 4.w,
      children: [
        Text(question, style: style?.copyWith(color: questionColor)),
        InkWell(
            onTap: onTap,
            child: Text(action, style: style?.copyWith(color: actionColor))),
      ],
    );
  }
}
