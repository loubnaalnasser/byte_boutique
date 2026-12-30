import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';
import '../../../../core/utils/text_styles.dart';
import '../../data/onboarding_data.dart';

class OnboardingPageWidget extends StatelessWidget {
  const OnboardingPageWidget(this.page, {super.key, required this.isFirst});
  final OnboardingPage page;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final k = c.maxWidth / 375;
        return Stack(
          children: [
            for (final d in page.doodles)
              Positioned(
                left: d.left * k,
                top: d.top.h,
                child: Image.asset(
                  'assets/images/png/${d.name}.png',
                  width: d.width * k.clamp(0.9, 1.2),
                ),
              ),
            Positioned(
              top: 328.h,
              left: 16,
              right: 16,
              child: Text(
                page.title,
                textAlign: TextAlign.center,
                style: TextStyles.style(
                  AppColor.grey100,
                  isFirst ? 30 : 34,
                  isFirst ? FontWeight.w900 : FontWeight.w700,
                  AppFont.raleway,
                  null,
                  1.3,
                ),
              ),
            ),
            if (page.subtitle != null)
              Positioned(
                top: 446.h,
                left: 16,
                right: 16,
                child: Text(
                  page.subtitle!,
                  textAlign: TextAlign.center,
                  style: TextStyles.pRegular16.copyWith(
                    color: AppColor.grey200,
                    height: 1.5,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
