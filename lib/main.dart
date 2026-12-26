import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const double maxContentWidth = 1400;

  // أي شاشة بتفتح أول؟
  Widget get _startScreen {
    // مؤقتة لحتى تجهز شاشة تسجيل الدخول
    const signIn = Scaffold(body: Center(child: Text('Sign In')));

    if (StorageService.token != null) return Scaffold();
    if (StorageService.onboardingSeen) return signIn;
    return const Scaffold(); //OnboardingView(next: signIn);
  }

  double designWidth(double w) {
    if (w < 600) return 375;
    if (w < 1024) return 700;
    if (w <= maxContentWidth) return 1100;
    return w * 1100 / maxContentWidth;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final dw = designWidth(constraints.maxWidth);
        final dh = constraints.maxHeight * dw / constraints.maxWidth;

        return ScreenUtilInit(
          designSize: Size(dw, dh),
          minTextAdapt: true,
          builder: (_, __) => MaterialApp(
            debugShowCheckedModeBanner: false,
            //  theme: AppTheme.lightTheme,
            builder: (context, child) {
              final mq = MediaQuery.of(context);
              return MediaQuery(
                data: mq.copyWith(
                  textScaler: mq.textScaler.clamp(
                    minScaleFactor: 0.9,
                    maxScaleFactor: 1.15,
                  ),
                ),
                child: ColoredBox(
                  color: Colors.white,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: maxContentWidth,
                      ),
                      child: child,
                    ),
                  ),
                ),
              );
            },
            home: _startScreen,
          ),
        );
      },
    );
  }
}
