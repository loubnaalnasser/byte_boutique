import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/app_color.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onCartTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onCartTap;

  // مراكز الأيقونات على محور X حسب الفيغما (375px)
  static const _items = [
    ('nav_home', 42.0),
    ('nav_favorite', 106.0),
    ('nav_notifications', 268.0),
    ('nav_profile', 332.0),
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(
      context,
    ).width.clamp(0.0, 430.0);

    final double bottomInset = MediaQuery.of(context).padding.bottom;

    // مقياس موحّد نسبةً لعرض الفيغما (375) -> يمنع أي تشويه على أي شاشة
    final double u = screenWidth / 375.0;
    final double barHeight = 106.0 * u;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,

          height: barHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // 1) ظل خلفية الشريط حسب الفيغما (#83AAD1 12%, X -1.5, Blur 4)
              Positioned(
                left: -1.5 * u,
                top: 0,
                width: screenWidth,
                height: barHeight,
                child: Opacity(
                  opacity: 0.12,
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 4 * u, sigmaY: 4 * u),
                    child: ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF83AAD1),
                        BlendMode.srcIn,
                      ),
                      child: SvgPicture.asset(
                        'assets/icons/nav_bg.svg',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
              ),

              // 2) خلفية الشريط البيضاء الأصلية من الفيغما (375×106)
              Positioned(
                left: 0,
                top: 0,
                width: screenWidth,
                height: barHeight,
                child: SvgPicture.asset(
                  'assets/icons/nav_bg.svg',
                  fit: BoxFit.fill,
                ),
              ),

              // 3) الأيقونات الأربعة (مراكز X: 42/106/268/332، مركز Y: 65)
              for (var i = 0; i < _items.length; i++)
                Positioned(
                  left: (_items[i].$2 - 24.0) * u,
                  top: (65.0 - 24.0) * u,
                  width: 48.0 * u,
                  height: 48.0 * u,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onTap(i),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/${_items[i].$1}.svg',
                        width: 24.0 * u,
                        height: 24.0 * u,
                        colorFilter: ColorFilter.mode(
                          i == currentIndex
                              ? AppColor
                                    .primary // #34C759
                              : AppColor.grey600, // #707B81
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),

              // 4) زر السلة الأخضر في المنتصف (56×56، Top = 0)
              Positioned(
                left: (187.5 - 28.0) * u, // 159.5 * u
                top: 0,
                width: 56.0 * u,
                height: 56.0 * u,
                child: GestureDetector(
                  onTap: onCartTap,
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColor.primary, // #34C759
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x995B9EE1),
                          blurRadius: 24.0 * u,
                          offset: Offset(0, 8.0 * u),
                        ),
                      ],
                    ),
                    child: SvgPicture.asset(
                      'assets/icons/nav_cart.svg',
                      width: 24.0 * u,
                      height: 24.0 * u,
                      colorFilter: const ColorFilter.mode(
                        AppColor.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // تمديد أبيض أسفل الشريط لأجهزة فيها شريط إيماءات سفلي (Safe Area)
        if (bottomInset > 0)
          Container(
            width: double.infinity,
            height: bottomInset,
            color: AppColor.white,
          ),
      ],
    );
  }
}
