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

  static const _items = [
    ('nav_home', 42.0),
    ('nav_favorite', 106.0),
    ('nav_notifications', 268.0),
    ('nav_profile', 332.0),
  ];

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.of(context).padding.bottom;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth; // يتمدد على كامل العرض
        final double u =
            (width > 430 ? 430 : width) /
            375.0; // يحافظ على حجم الأيقونات والارتفاع
        final double barHeight = 106.0 * u;

        return SizedBox(
          width: width,
          height: barHeight + bottomInset,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: width,
                height: barHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: -1.5 * u,
                      top: 0,
                      width: width,
                      height: barHeight,
                      child: Opacity(
                        opacity: 0.12,
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(
                            sigmaX: 4 * u,
                            sigmaY: 4 * u,
                          ),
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
                    Positioned(
                      left: 0,
                      top: 0,
                      width: width,
                      height: barHeight,
                      child: SvgPicture.asset(
                        'assets/icons/nav_bg.svg',
                        fit: BoxFit.fill,
                      ),
                    ),
                    for (var i = 0; i < _items.length; i++)
                      Positioned(
                        left: width * (_items[i].$2 / 375.0) - (24.0 * u),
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
                                    ? AppColor.primary
                                    : AppColor.grey600,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      left: (width / 2) - (28.0 * u),
                      top: 0,
                      width: 56.0 * u,
                      height: 56.0 * u,
                      child: GestureDetector(
                        onTap: onCartTap,
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColor.primary,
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
              if (bottomInset > 0)
                Container(
                  width: width,
                  height: bottomInset,
                  color: AppColor.white,
                ),
            ],
          ),
        );
      },
    );
  }
}
