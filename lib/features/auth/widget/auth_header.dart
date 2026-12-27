import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(title, textAlign: TextAlign.center, style: styles.headlineLarge),
        SizedBox(height: 8.h),
        Text(
          'Fill Your Details Or Continue With\nSocial Media',
          textAlign: TextAlign.center,
          style: styles.bodyLarge,
        ),
      ],
    );
  }
}
