// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/utils/app_color.dart';
// import '../../../../core/utils/app_font.dart';
// import '../../../../core/utils/text_styles.dart';
// import '../../data/onboarding_data.dart';
//
// class OnboardingPageWidget extends StatelessWidget {
//   const OnboardingPageWidget(this.page, {super.key, required this.isFirst});
//   final OnboardingPage page;
//   final bool isFirst;
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: SizedBox(
//         width: 375.r,
//         height: 812.r,
//         child: Stack(
//           children: [
//             for (final d in page.doodles)
//               Positioned(
//                 left: d.left.r,
//                 top: d.top.r,
//                 child: Image.asset(
//                   'assets/images/png/${d.name}.png',
//                   width: d.width.r,
//                 ),
//               ),
//             Positioned(
//               top: 328.r,
//               left: 16.r,
//               right: 16.r,
//               child: Text(
//                 page.title,
//                 textAlign: TextAlign.center,
//                 style: TextStyles.style(
//                   AppColor.grey100,
//                   isFirst ? 30 : 34,
//                   isFirst ? FontWeight.w900 : FontWeight.w700,
//                   AppFont.raleway,
//                   null,
//                   1.3,
//                 ),
//               ),
//             ),
//             if (page.subtitle != null)
//               Positioned(
//                 top: 446.r,
//                 left: 16.r,
//                 right: 16.r,
//                 child: Text(
//                   page.subtitle!,
//                   textAlign: TextAlign.center,
//                   style: TextStyles.pRegular16.copyWith(
//                     color: AppColor.grey200,
//                     height: 1.5,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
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
    return Stack(
      children: [
        for (final d in page.doodles)
          Positioned(
            // مركز الرسمة يتبع العرض، وحجمها متناسق
            left: (d.left + d.width / 2).w - (d.width / 2).r,
            top: d.top.h,
            child: Image.asset(
              'assets/images/png/${d.name}.png',
              width: d.width.r,
            ),
          ),
        Positioned(
          top: 328.h,
          left: 16.w,
          right: 16.w,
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
            left: 16.w,
            right: 16.w,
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
  }
}
