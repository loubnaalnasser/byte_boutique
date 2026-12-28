import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/utils/app_color.dart';
import 'core/widget/custom_bottom_navigation_bar.dart';

void main() => runApp(
  ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (_, _) => const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavTestScreen(),
    ),
  ),
);

class NavTestScreen extends StatefulWidget {
  const NavTestScreen({super.key});

  @override
  State<NavTestScreen> createState() => _NavTestScreenState();
}

class _NavTestScreenState extends State<NavTestScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColor.grey50,
      body: Center(child: Text('Page $currentIndex')),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
      ),
    );
  }
}
