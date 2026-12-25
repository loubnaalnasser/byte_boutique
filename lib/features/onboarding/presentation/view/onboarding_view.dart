// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/services/storage_service.dart';
// import '../../../../core/utils/app_color.dart';
// import '../../../../core/utils/text_styles.dart';
// import '../../../../core/widget/app_button.dart';
// import '../widget/onboarding_page.dart';
//
// /// شاشة الترحيب: 3 صفحات مع المؤشر والزر
// class OnboardingView extends StatefulWidget {
//   const OnboardingView({super.key, required this.next});
//
//   final Widget next; // الشاشة اللي بعدها (تسجيل الدخول)
//
//   @override
//   State<OnboardingView> createState() => _OnboardingViewState();
// }
//
// class _OnboardingViewState extends State<OnboardingView> {
//   // خط عنوان الصفحة 2 و 3
//   static TextStyle _bigTitle() => TextStyle(
//     fontFamily: 'Raleway',
//     fontSize: 34.sp,
//     fontWeight: FontWeight.w700,
//     height: 1.3,
//     color: AppColor.grey100,
//   );
//
//   // معلومات الصفحات التلاتة (النصوص متل Figma حرفياً، حتى WELLCOME)
//   late final List<OnboardingData> _pages = [
//     OnboardingData(
//       title: 'WELLCOME TO\nBYTE BOUTIQUE',
//       titleStyle: () => TextStyles.rBlack30Grey100
//           .copyWith(height: 1.15)
//           .copyWith(fontFamily: 'Raleway'),
//       titleTop: 335,
//       decorations: const [
//         PageDecoration('spark', 56, 103, 35),
//         PageDecoration('smile_1', 256, 173, 51),
//         PageDecoration('wave', 111, 416, 140),
//         PageDecoration('branch_right', 274, 544, 60),
//         PageDecoration('branch_left', 27, 625, 87),
//       ],
//     ),
//     const OnboardingData(
//       title: 'Let’s Start Journey',
//       titleStyle: _bigTitle,
//       titleTop: 327,
//       subtitle: 'Smart, Gorgeous & Fashionable\nCollection Explor Now',
//       decorations: [
//         PageDecoration('branch_top', 59, 115, 60),
//         PageDecoration('smile_2', 301, 121, 51),
//       ],
//     ),
//     const OnboardingData(
//       title: 'You Have The\nPower To',
//       titleStyle: _bigTitle,
//       titleTop: 327,
//       subtitle: 'There Are Many Beautiful And Attractive\nPlants To Your Room',
//       decorations: [PageDecoration('smile_3', 49, 124, 82)],
//     ),
//   ];
//
//   final _controller = PageController(); // بيتحكم بتقليب الصفحات
//   int _index = 0; // رقم الصفحة الحالية (بيبلش من 0)
//
//   @override
//   void dispose() {
//     _controller.dispose(); // تنظيف الذاكرة
//     super.dispose();
//   }
//
//   Future<void> _onPressed() async {
//     // إذا لسا ما وصلنا لآخر صفحة: روح عالتالية
//     if (_index < _pages.length - 1) {
//       _controller.nextPage(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeInOut,
//       );
//       return;
//     }
//     // آخر صفحة: احفظ إنو شافها، وروح على تسجيل الدخول
//     await StorageService.setOnboardingSeen();
//     if (!mounted) return;
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => widget.next),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.grey900, // #282828
//       body: Stack(
//         children: [
//           // الصفحات اللي بتتقلب
//           PageView.builder(
//             controller: _controller,
//             itemCount: _pages.length,
//             onPageChanged: (i) => setState(() => _index = i),
//             itemBuilder: (_, i) => OnboardingPage(data: _pages[i]),
//           ),
//           // المؤشر: الحالي أبيض وطويل، والباقي أخضر
//           Positioned(
//             top: 565.h,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(
//                 _pages.length,
//                 (i) => AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   width: i == _index ? 42.w : 28.w,
//                   height: 5.h,
//                   margin: EdgeInsets.symmetric(horizontal: 5.w),
//                   decoration: BoxDecoration(
//                     color: i == _index ? AppColor.white : AppColor.primary,
//                     borderRadius: BorderRadius.circular(3.r),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           // الزر
//           Positioned(
//             top: 725.h,
//             left: 20.w,
//             right: 20.w,
//             child: AppButton(
//               text: _index == 0 ? 'Get Started' : 'Next',
//               color: AppColor.grey100,
//               textColor: AppColor.grey900,
//               onPressed: _onPressed,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
