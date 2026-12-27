import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/core/utils/app_color.dart';
import 'package:project1/core/utils/text_styles.dart';
import 'package:project1/core/widget/app_button.dart';
import 'package:project1/features/my_cart/data/service/cart_service.dart';
import 'package:project1/features/my_cart/presentation/widget/cart_item_card.dart';


class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: ValueListenableBuilder(
        valueListenable: CartService.items,
        builder: (context, items, _) {
          final subtotal = CartService.subtotal;
          final delivery = items.isEmpty ? 0.0 : CartService.delivery;
          return SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ScreenHeader(title: 'My Cart'),
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 10.h),
                  child: Text('${items.length} Item',
                      style: TextStyles.pMedium16
                          .copyWith(color: AppColor.blueGrey900)),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => SizedBox(height: 14.h),
                    itemBuilder: (_, i) => CartItemCard(
                      key: ValueKey(items[i].product.id),
                      item: items[i],
                    ),
                  ),
                ),
                Container(
                  color: AppColor.white,
                  padding: EdgeInsets.fromLTRB(20.w, 32.h, 20.w, 32.h),
                  child: Column(
                    children: [
                      _row('Subtotal', subtotal),
                      SizedBox(height: 8.h),
                      _row('Delivery', delivery),
                      SizedBox(height: 16.h),
                      // الخط المتقطع
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          28,
                          (_) => Container(
                              width: 6.w,
                              height: 2.h,
                              color: AppColor.grey500),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      _row('Total Cost', subtotal + delivery, isTotal: true),
                      SizedBox(height: 30.h),
                      AppButton(text: 'Checkout', onPressed: () {}),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _row(String label, double value, {bool isTotal = false}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyles.rMedium16
                  .copyWith(color: isTotal ? null : AppColor.grey600)),
          Text('\$${value.toStringAsFixed(2)}',
              style: TextStyles.pMedium16.copyWith(
                  color: isTotal ? AppColor.primary : AppColor.blueGrey900)),
        ],
      );
}
