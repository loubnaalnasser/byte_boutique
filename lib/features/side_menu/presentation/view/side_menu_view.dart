import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    return Scaffold(
      backgroundColor: AppColor.grey900,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(20.w, 34.h, 20.w, 20.h),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 16.w),
                child: Image.asset('assets/images/avatar.png', width: 96.r),
              ),
            ),
            SizedBox(height: 14.h),
            Padding(
              padding: EdgeInsets.only(left: 15.w),
              child: Text(
                name,
                style: TextStyles.rMedium16.copyWith(
                  color: AppColor.white,
                  fontSize: 20.sp,
                ),
              ),
            ),
            SizedBox(height: 40.h),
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
            Divider(
              color: AppColor.white,
              thickness: 2,
              height: 48.h,
              indent: 11.w,
              endIndent: 14.w,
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
    );
  }
}
