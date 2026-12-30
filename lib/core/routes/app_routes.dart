import 'package:flutter/material.dart';

import '../../features/auth/register/presentation/view/register_page.dart';
import '../../features/auth/sign_in/presentation/view/sign_in_page.dart';
import '../../features/favorites/presentation/view/favorites_page.dart';
import '../../features/home/presentation/view/home_page.dart';
import '../../features/my_cart/presentation/view/cart_page.dart';
import '../../features/notifications/presentation/view/notifications_page.dart';
import '../../features/onboarding/presentation/view/onboarding_screen.dart';
import '../../features/product_details/presentation/view/product_details_page.dart';
import '../../features/profile/presentation/view/profile_page.dart';
import '../../features/side_menu/presentation/view/side_menu_view.dart';

Route<dynamic> appRoute(RouteSettings settings) => MaterialPageRoute(
  settings: settings,
  builder: (context) => switch (settings.name) {
    '/onboarding' => const OnboardingScreen(),
    '/sign-in' => SignInPage(
      onSignedIn: (_) =>
          Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false),
      onRegister: () => Navigator.pushNamed(context, '/register'),
    ),
    '/register' => const RegisterPage(),
    '/home' => const HomePage(),
    '/profile' => const ProfilePage(),
    '/notifications' => const NotificationsPage(),
    '/menu' => const SideMenuView(),
    '/favorite' => FavoritesPage(),
    '/cart' => CartPage(),
    '/product' => ProductDetailsPage(productId: settings.arguments as int),
    _ => Scaffold(
      appBar: AppBar(),
      body: Center(child: Text('${settings.name} (قيد العمل)')),
    ),
  },
);
