import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/app_button.dart';

class LoadError extends StatelessWidget {
  final VoidCallback onRetry;

  const LoadError({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Something went wrong. Check your connection.',
              textAlign: TextAlign.center,
              style: TextStyles.rMedium16,
            ),
            SizedBox(height: 16.h),
            AppButton(text: 'Try Again', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
