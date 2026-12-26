import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/app_color.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    this.size = 96,
    this.showBadge = false,
    this.onBadgeTap,
  }) : assert(size > 0);

  final double size;
  final bool showBadge;
  final VoidCallback? onBadgeTap;

  @override
  Widget build(BuildContext context) {
    final diameter = size.w;
    final image = ClipOval(
      child: SizedBox.square(
        dimension: diameter,
        child: Image.asset(
          'assets/images/png/avatar.png',
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const ColoredBox(
            color: AppColor.grey50,
            child: Icon(Icons.person_outline, color: AppColor.grey600),
          ),
        ),
      ),
    );

    if (!showBadge) return image;

    final badgeSize = diameter / 4;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        image,
        Positioned(
          right: diameter * 0.08,
          bottom: -diameter * 0.025,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColor.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppColor.white, width: badgeSize / 20),
            ),
            child: SizedBox.square(
              dimension: badgeSize,
              child: Icon(
                Icons.edit_outlined,
                size: badgeSize / 2,
                color: AppColor.white,
              ),
            ),
          ),
        ),
        if (onBadgeTap != null)
          Positioned(
            right: 0,
            bottom: 0,
            child: Semantics(
              label: 'Edit profile picture',
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onBadgeTap,
                child: SizedBox.square(
                  dimension: diameter.clamp(0.0, 48.0).toDouble(),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
