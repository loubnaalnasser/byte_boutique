import 'package:flutter/material.dart';

import '../../features/onboarding/presentation/view/onboarding_screen.dart';
import '../../features/side_menu/presentation/view/side_menu_view.dart';

/// كل عضو يضيف شاشته هون
Route<dynamic> appRoute(RouteSettings settings) => MaterialPageRoute(
  settings: settings,
  builder: (_) => switch (settings.name) {
    '/onboarding' => const OnboardingScreen(),
    '/menu' => const SideMenuView(),
    _ => Scaffold(
      appBar: AppBar(),
      body: Center(child: Text('${settings.name} (قيد العمل)')),
    ),
  },
);
