import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onCartTap;
  final bool hasNotificationDot;

  const HomeHeader({
    super.key,
    this.onMenuTap,
    this.onCartTap,
    this.hasNotificationDot = true,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double u =
            (constraints.maxWidth > 430 ? 430 : constraints.maxWidth) / 375.0;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20 * u),
          child: SizedBox(
            height: 52 * u,
            child: Row(
              children: [
                GestureDetector(
                  onTap: onMenuTap,
                  behavior: HitTestBehavior.opaque,
                  child: SizedBox(
                    width: 32 * u,
                    height: 32 * u,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24 * u,
                          height: 2.2 * u,
                          decoration: BoxDecoration(
                            color: AppColor.grey900,
                            borderRadius: BorderRadius.circular(2 * u),
                          ),
                        ),
                        SizedBox(height: 5 * u),
                        Container(
                          width: 14 * u,
                          height: 2.2 * u,
                          decoration: BoxDecoration(
                            color: AppColor.blue,
                            borderRadius: BorderRadius.circular(2 * u),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            right: 4 * u,
                            bottom: 14 * u,
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/sparkle.svg',
                            width: 14 * u,
                            height: 14 * u,
                          ),
                        ),
                        Text(
                          'Explore',
                          style: TextStyle(
                            color: AppColor.grey900,
                            fontFamily: AppFont.raleway,
                            fontWeight: FontWeight.w700,
                            fontSize: 32 * u,
                            height: 38 / 32,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: onCartTap,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 44 * u,
                        height: 44 * u,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColor.white,
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/bag.svg',
                          width: 22 * u,
                          height: 22 * u,
                        ),
                      ),
                      if (hasNotificationDot)
                        Positioned(
                          top: 2 * u,
                          right: 3 * u,
                          child: Container(
                            width: 8 * u,
                            height: 8 * u,
                            decoration: const BoxDecoration(
                              color: AppColor.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
