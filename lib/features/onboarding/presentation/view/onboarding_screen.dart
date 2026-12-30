import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/services/storage_service.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/app_button.dart';
import '../../data/onboarding_data.dart';
import '../widget/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = PageController();
  int index = 0;

  Future<void> _next() async {
    if (index < onboardingPages.length - 1) {
      await controller.nextPage(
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
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColor.grey900,
      body: Center(
        child: SizedBox(
          width: screen < 600 ? screen : 500,
          child: Stack(
            children: [
              PageView.builder(
                controller: controller,
                itemCount: onboardingPages.length,
                onPageChanged: (i) => setState(() => index = i),
                itemBuilder: (_, i) =>
                    OnboardingPageWidget(onboardingPages[i], isFirst: i == 0),
              ),
              Positioned(
                top: 568.h,
                left: 0,
                right: 0,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      onboardingPages.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: EdgeInsets.symmetric(horizontal: 5.r),
                        width: (i == index ? 42 : 28).r,
                        height: 5.r,
                        decoration: BoxDecoration(
                          color: i == index ? AppColor.white : AppColor.primary,
                          borderRadius: BorderRadius.circular(3.r),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 36.h,
                child: AppButton(
                  text: index == 0 ? 'Get Started' : 'Next',
                  color: AppColor.grey100,
                  textColor: AppColor.grey900,
                  textStyle: TextStyles.rMedium14,
                  onPressed: _next,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
