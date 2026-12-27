import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';

/// صورة المنتج مع القوس وزري التقليب
class ProductStage extends StatelessWidget {
  const ProductStage({
    super.key,
    required this.image,
    required this.onPrevious,
    required this.onNext,
  });

  final String image;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned.fill(child: CustomPaint(painter: _ArcPainter())),
          Positioned(
            top: 0,
            bottom: 32.h,
            child: Image.network(image, width: 220.w, fit: BoxFit.contain),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: 40.w,
              height: 18.h,
              decoration: BoxDecoration(
                color: AppColor.grey600,
                borderRadius: BorderRadius.circular(9.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _arrow(Icons.chevron_left, onPrevious),
                  _arrow(Icons.chevron_right, onNext),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _arrow(IconData icon, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Icon(icon, size: 16.r, color: AppColor.white),
      );
}

class _ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
        12, size.height - 74, size.width - 24, 66);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..shader = const LinearGradient(
        colors: [Color(0x00707B81), Color(0xFF2563EB), Color(0x00707B81)],
      ).createShader(rect);
    canvas.drawArc(rect, 0, 3.1416, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
