import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';

class ProductImage extends StatelessWidget {
  final String url;

  const ProductImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    Widget fallback(BuildContext _, Object __, StackTrace? ___) =>
        Icon(Icons.checkroom, size: 48.r, color: AppColor.grey500);

    if (url.startsWith('assets/')) {
      return Image.asset(url, fit: BoxFit.contain, errorBuilder: fallback);
    }
    return Image.network(url, fit: BoxFit.contain, errorBuilder: fallback);
  }
}
