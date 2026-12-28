import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/app_button.dart';

class CartSummary extends StatelessWidget {
  final double subtotal;
  final double delivery;
  final VoidCallback? onCheckout;

  const CartSummary({
    super.key,
    required this.subtotal,
    required this.delivery,
    this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.white,
      padding: EdgeInsets.all(20.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _row('Subtotal', subtotal),
          _row('Delivery', delivery),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Row(
              children: List.generate(
                28,
                (_) => Expanded(
                  child: Container(
                    height: 2.h,
                    margin: EdgeInsets.symmetric(horizontal: 2.5.w),
                    color: AppColor.grey200,
                  ),
                ),
              ),
            ),
          ),
          _row('Total Cost', subtotal + delivery, color: AppColor.primary),
          SizedBox(height: 16.h),
          AppButton(text: 'Checkout', onPressed: onCheckout),
        ],
      ),
    );
  }

  Widget _row(String label, double value, {Color? color}) => Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyles.rMedium16.copyWith(color: AppColor.grey600),
            ),
            Text(
              '\$${value.toStringAsFixed(2)}',
              style: TextStyles.pMedium16.copyWith(color: color),
            ),
          ],
        ),
      );
}
