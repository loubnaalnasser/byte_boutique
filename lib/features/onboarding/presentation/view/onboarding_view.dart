//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/services/storage_service.dart';
// import '../../../../core/utils/app_color.dart';
// import '../../../../core/utils/text_styles.dart';
// import '../../../../core/widget/app_button.dart';
// import '../../data/onboarding_data.dart';
// import '../widget/onboarding_page.dart';
//
// class OnboardingView extends StatefulWidget {
//   const OnboardingView({super.key});
//
//   @override
//   State<OnboardingView> createState() => _OnboardingViewState();
// }
//
// class _OnboardingViewState extends State<OnboardingView> {
//   final _controller = PageController();
//   int _index = 0;
//
//   Future<void> _next() async {
//     if (_index < onboardingPages.length - 1) {
//       await _controller.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//       return;
//     }
//     await StorageService.setSeenOnboarding();
//     if (mounted) Navigator.pushReplacementNamed(context, '/sign-in');
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.grey900,
//       body: Stack(
//         children: [
//           PageView.builder(
//             controller: _controller,
//             itemCount: onboardingPages.length,
//             onPageChanged: (i) => setState(() => _index = i),
//             itemBuilder: (_, i) =>
//                 OnboardingPageWidget(onboardingPages[i], isFirst: i == 0),
//           ),
//           Positioned(
//             top: 568.h,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(
//                 onboardingPages.length,
//                 (i) => AnimatedContainer(
//                   duration: const Duration(milliseconds: 250),
//                   margin: EdgeInsets.symmetric(horizontal: 5.r),
//                   width: (i == _index ? 42 : 28).r,
//                   height: 5.r,
//                   decoration: BoxDecoration(
//                     color: i == _index ? AppColor.white : AppColor.primary,
//                     borderRadius: BorderRadius.circular(3.r),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             left: 20.w,
//             right: 20.w,
//             bottom: 36.h,
//             child: AppButton(
//               text: _index == 0 ? 'Get Started' : 'Next',
//               color: AppColor.grey100,
//               textColor: AppColor.grey900,
//               textStyle: TextStyles.rMedium14,
//               onPressed: _next,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/services/storage_service.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/app_button.dart';
import '../../data/onboarding_data.dart';
import '../widget/onboarding_page.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _controller = PageController();
  int _index = 0;

  Future<void> _next() async {
    if (_index < onboardingPages.length - 1) {
      await _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }
    await StorageService.setSeenOnboarding();
    if (mounted) Navigator.pushReplacementNamed(context, '/sign-in');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey900,
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: onboardingPages.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) =>
                OnboardingPageWidget(onboardingPages[i], isFirst: i == 0),
          ),
          Positioned(
            top: 568.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingPages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(horizontal: 5.r),
                  width: (i == _index ? 48 : 34).r,
                  height: 6.r,
                  decoration: BoxDecoration(
                    color: i == _index ? AppColor.white : AppColor.primary,
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 20.w,
            right: 20.w,
            bottom: 36.h,
            child: AppButton(
              text: _index == 0 ? 'Get Started' : 'Next',
              color: AppColor.grey100,
              textColor: AppColor.grey900,
              textStyle: TextStyles.rMedium16,
              onPressed: _next,
            ),
          ),
        ],
      ),
    );
  }
}
