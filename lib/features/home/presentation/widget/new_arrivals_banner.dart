import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';

class NewArrivalsBanner extends StatelessWidget {
  final VoidCallback? onTap;

  const NewArrivalsBanner({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double u =
            (constraints.maxWidth > 430 ? 430 : constraints.maxWidth) / 375.0;
        final double h = 95 * u;

        return GestureDetector(
          onTap: onTap,
          child: SizedBox(
            width: double.infinity,
            height: h,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: h,
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(16 * u),
                  ),
                ),

                _buildStar(
                  left: 310,
                  top: 15,
                  color: const Color(0xFF8D8D8D),
                  opacity: 0.20,
                  u: u,
                ),
                _buildStar(
                  left: 130,
                  top: 4,
                  color: const Color(0xFF636363),
                  opacity: 0.20,
                  u: u,
                ),
                _buildStar(
                  left: 158,
                  top: 66,
                  color: const Color(0xFF8D8D8D),
                  opacity: 0.20,
                  u: u,
                ),
                _buildStar(
                  left: 8,
                  top: 60,
                  color: const Color(0xFF000000),
                  opacity: 0.26,
                  u: u,
                ),

                Positioned(
                  left: 22 * u,
                  top: 20 * u,
                  child: SizedBox(
                    width: 131 * u,
                    height: 55 * u,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Summer Sale',
                            style: TextStyle(
                              color: AppColor.grey700,
                              fontFamily: AppFont.poppins,
                              fontWeight: FontWeight.w400,
                              fontSize: 11 * u,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(height: 8 * u),
                          Text(
                            '15% OFF',
                            maxLines: 1,
                            style: TextStyle(
                              color: AppColor.purple,
                              fontFamily: AppFont.futura,
                              fontWeight: FontWeight.w900,
                              fontSize: 36 * u,
                              letterSpacing: -0.72 * u,
                              height: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  left: 176 * u,
                  top: 12 * u,
                  child: SvgPicture.asset(
                    'assets/icons/new.svg',
                    width: 26 * u,
                    height: 26 * u,
                  ),
                ),

                Positioned(
                  left: 191.76 * u,
                  top: -24.24 * u,
                  child: Image.asset(
                    'assets/images/png/summer_tshirt.png',
                    width: 99 * u,
                    height: 99 * u,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStar({
    required double left,
    required double top,
    required Color color,
    required double opacity,
    required double u,
  }) {
    return Positioned(
      left: left * u,
      top: top * u,
      child: Opacity(
        opacity: opacity,
        child: SvgPicture.asset(
          'assets/icons/star.svg',
          width: 15.48 * u,
          height: 16.73 * u,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
      ),
    );
  }
}
