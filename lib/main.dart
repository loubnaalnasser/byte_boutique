import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routes/app_routes.dart';
import 'features/favorites/data/favorites_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تحميل المفضلة من SharedPreferences قبل تشغيل التطبيق
  await FavoritesStore.load();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // مقاس الفيغما بالضبط
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Byte Boutique',
          theme: ThemeData(useMaterial3: true),
          initialRoute: '/home', // نبلّش مباشرة من الرئيسية للتجربة
          onGenerateRoute: appRoute, // نستخدم روابط الفريق (app_routes.dart)
        );
      },
    );
  }
}
