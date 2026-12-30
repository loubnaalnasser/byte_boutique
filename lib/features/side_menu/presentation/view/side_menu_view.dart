import 'package:flutter/material.dart';
import 'package:project1/core/widget/user_avatar.dart';

import '../../../../core/services/storage_service.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../data/menu_items.dart';
import '../widget/side_menu_item.dart';

class SideMenuView extends StatelessWidget {
  const SideMenuView({super.key, this.name = 'Programmer X'});
  final String name;

  Future<void> _signOut(BuildContext context) async {
    await StorageService.clearToken();
    if (context.mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/sign-in', (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColor.grey900,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: (screen * 0.6).clamp(360.0, 600.0),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 34, 20, 20),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox.square(
                    dimension: (screen * 0.12).clamp(96.0, 140.0),
                    child: const UserAvatar(),
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    name,
                    style: TextStyles.rMedium16.copyWith(
                      color: AppColor.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                for (final item in menuItems)
                  SideMenuItem(
                    icon: item.icon,
                    title: item.title,
                    onTap: () {
                      final route = item.route;
                      if (route != null) {
                        Navigator.pushNamed(context, route);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${item.title}: coming soon')),
                        );
                      }
                    },
                  ),
                const Divider(
                  color: AppColor.white,
                  thickness: 2,
                  height: 48,
                  indent: 11,
                  endIndent: 14,
                ),
                SideMenuItem(
                  icon: 'logout',
                  title: 'Sign Out',
                  showArrow: false,
                  onTap: () => _signOut(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
