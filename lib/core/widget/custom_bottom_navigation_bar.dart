import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/app_color.dart';

/// الشريط السفلي المشترك
/// الأرقام: 0 الرئيسية، 1 المفضلة، 2 الإشعارات، 3 البروفايل
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex, // الأيقونة الخضرا
    required this.onTap,
    required this.onCartTap, // زر السلة اللي بالنص
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onCartTap;

  // (اسم الأيقونة، مكان مركزها من اليسار)
  static const _items = [
    ('nav_home', 42.0),
    ('nav_favorite', 106.0),
    ('nav_notifications', 268.0),
    ('nav_profile', 332.0),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 107.h,
      child: Stack(
        children: [
          // الخلفية البيضا مع الانحناء
          Positioned.fill(
            child: SvgPicture.asset(
              'assets/icons/nav_bg.svg',
              fit: BoxFit.fill,
            ),
          ),
          // الأيقونات الأربعة
          for (var i = 0; i < _items.length; i++)
            Positioned(
              left: _items[i].$2.w - 24.w,
              top: 65.h - 24.w,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque, // ليسهل الكبس
                onTap: () => onTap(i),
                child: SizedBox.square(
                  dimension: 48.w,
                  child: Center(
                    child: _icon(
                      _items[i].$1,
                      i == currentIndex ? AppColor.primary : AppColor.grey600,
                    ),
                  ),
                ),
              ),
            ),
          // زر السلة
          Positioned(
            left: 187.5.w - 28.w,
            top: 1.h,
            child: GestureDetector(
              onTap: onCartTap,
              child: Container(
                width: 56.w,
                height: 56.w, // نفس العرض ليضل دائرة
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x995B9EE1), // الظل المزرق
                      blurRadius: 24.r,
                      offset: Offset(0, 8.h),
                    ),
                  ],
                ),
                child: _icon('nav_cart', AppColor.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _icon(String name, Color color) => SvgPicture.asset(
    'assets/icons/$name.svg',
    width: 25.w,
    height: 25.w,
    colorFilter: ColorFilter.mode(color, BlendMode.srcIn), // تلوين
  );
}
