import 'package:flutter/material.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;
  final bool semiBoldTitle;

  const SectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
    this.semiBoldTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double u =
            (constraints.maxWidth > 430 ? 430 : constraints.maxWidth) / 375.0;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: AppColor.grey900,
                fontFamily: AppFont.raleway,
                fontWeight: semiBoldTitle ? FontWeight.w600 : FontWeight.w500,
                fontSize: 16 * u,
                height: semiBoldTitle ? 1.0 : (24 / 16),
              ),
            ),
            if (onSeeAll != null)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onSeeAll,
                child: Text(
                  'See all',
                  style: TextStyle(
                    color: AppColor.primary,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                    fontSize: 12 * u,
                    height: 16 / 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
