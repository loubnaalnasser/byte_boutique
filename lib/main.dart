import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
<<<<<<< HEAD
import 'features/home/presentation/view/home_page.dart';
=======
>>>>>>> 7be2560b10cb2292faac2b92df06897829b9965b

import 'core/routes/app_routes.dart';
import 'core/services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  String get _start {
    if (!StorageService.seenOnboarding) return '/onboarding';
    return StorageService.token == null ? '/sign-in' : '/home';
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      fontSizeResolver: (size, screen) =>
      screen.radius(1).clamp(0.9, 2.0) * size,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        builder: (context, child) => MediaQuery.withClampedTextScaling(
          minScaleFactor: 0.9,
          maxScaleFactor: 1.15,
          child: child!,
        ),
        initialRoute: _start,
        onGenerateInitialRoutes: (name) => [
          appRoute(RouteSettings(name: name)),
        ],
        onGenerateRoute: appRoute,
      ),
    );
  }
}
