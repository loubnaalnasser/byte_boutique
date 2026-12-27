import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/core/utils/app_color.dart';
import 'package:project1/core/utils/text_styles.dart';
import 'package:project1/features/my_cart/data/model/cart_item.dart';


/// سطر بالسلة: سحب لليمين = الكمية، سحب لليسار = حذف
class CartItemCard extends StatefulWidget {
  const CartItemCard({super.key, required this.item});
  final CartItem item;

  @override
  State<CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends State<CartItemCard> {
  int _side = 0; // 1 الكمية، -1 الحذف، 0 مسكر

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return GestureDetector(
      onHorizontalDragEnd: (d) {
        final v = d.primaryVelocity ?? 0;
        if (v == 0) return;
        setState(() => _side = (_side + (v > 0 ? 1 : -1)).clamp(-1, 1));
      },
      child: SizedBox(
        height: 104.h,
        child: Row(
          children: [
            if (_side == 1) ...[_quantity(item), SizedBox(width: 10.w)],
            Expanded(child: _card(item)),
            if (_side == -1) ...[SizedBox(width: 10.w), _delete(item)],
          ],
        ),
      ),
    );
  }

  Widget _card(CartItem item) => Container(
        padding: EdgeInsets.all(9.r),
        decoration: _box(AppColor.white),
        child: Row(
          children: [
            Container(
              width: 87.r,
              height: 87.r,
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColor.grey50,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Image.network(item.product.image, fit: BoxFit.contain),
            ),
            SizedBox(width: 24.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.rMedium14),
                  SizedBox(height: 6.h),
                  Text('\$${item.total.toStringAsFixed(2)}',
                      style: TextStyles.pMedium14),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _quantity(CartItem item) => Container(
        width: 58.w,
        decoration: _box(AppColor.primary),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _icon(Icons.add, () => CartService.changeQuantity(item, 1)),
            Text('${item.quantity}',
                style: TextStyles.pRegular12.copyWith(color: AppColor.white)),
            _icon(Icons.remove, () => CartService.changeQuantity(item, -1)),
          ],
        ),
      );

  Widget _delete(CartItem item) => Container(
        width: 58.w,
        decoration: _box(AppColor.red),
        child: Center(
          child: _icon(Icons.delete_outline, () => CartService.remove(item)),
        ),
      );

  Widget _icon(IconData icon, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Icon(icon, color: AppColor.white, size: 22.r),
      );

  BoxDecoration _box(Color color) =>
      BoxDecoration(color: color, borderRadius: BorderRadius.circular(8.r));
}
