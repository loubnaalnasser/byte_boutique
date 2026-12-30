import 'package:flutter/material.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';

class CategoryItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double u = (constraints.maxWidth / 157).clamp(0.8, 1.15);
        return GestureDetector(
          onTap: onTap,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? AppColor.primary : AppColor.white,
              borderRadius: BorderRadius.circular(8 * u),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  offset: Offset(0, 2 * u),
                  blurRadius: 48 * u,
                ),
              ],
            ),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? AppColor.white : AppColor.grey900,
                fontFamily: AppFont.poppins,
                fontWeight: FontWeight.w400,
                fontSize: 12 * u,
                letterSpacing: 1 * u,
                height: 1.0,
              ),
            ),
          ),
        );
      },
    );
  }
}
