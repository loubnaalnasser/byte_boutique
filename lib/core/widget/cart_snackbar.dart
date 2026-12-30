import 'package:flutter/material.dart';
import '../utils/app_color.dart';

void showAddedToCartSnackBar(BuildContext context, String productTitle) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text('$productTitle added to cart'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        backgroundColor: AppColor.grey900,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
}
