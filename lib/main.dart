import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/services/storage_service.dart';
import 'features/onboarding/presentation/view/onboarding_view.dart';
import 'features/side_menu/presentation/view/side_menu_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // لازم قبل أي await
  await StorageService.init(); // تجهيز الذاكرة
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // أي شاشة بتفتح أول؟
  Widget get _startScreen {
    const home = TempScreen();
    const signIn = TempScreen();
    if (StorageService.token != null) return home; // مسجل دخول
    if (StorageService.onboardingSeen) return signIn; // شاف الترحيب
    return const OnboardingView(next: signIn); // أول مرة
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // قياس التصميم
      minTextAdapt: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: _startScreen,
      ),
    );
  }
}

/// مؤقتة لتشوفي القائمة الجانبية، بتنمسح لما يجهز Home و Sign in
class TempScreen extends StatelessWidget {
  const TempScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (menuContext) => Scaffold(
                body: SideMenuView(
                  name: 'Programmer X',
                  onItemTap: (_) {},
                  onSignedOut: () => Navigator.pop(menuContext),
                ),
              ),
            ),
          ),
          child: const Text('Open Side Menu'),
        ),
      ),
    );
  }
}
