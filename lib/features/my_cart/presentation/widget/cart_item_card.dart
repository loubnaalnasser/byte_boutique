import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../product_details/presentation/widget/product_image.dart';
import '../../data/model/cart_item_model.dart';

class CartItemCard extends StatefulWidget {
  final CartItemModel item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  State<CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends State<CartItemCard> {
  int side = 0; // 1 الكمية، -1 الحذف، 0 مسكر

  void _toggle(int target) =>
      setState(() => side = side == target ? 0 : target);

  @override
  Widget build(BuildContext context) {
    final product = widget.item.product;
    return SizedBox(
      height: 104.h,
      child: Row(
        children: [
          _panel(side == 1, AppColor.primary, EdgeInsets.only(right: 10.w), [
            _button(Icons.add, widget.onIncrease),
            Text(
              '${widget.item.quantity}',
              style: TextStyles.rMedium14.copyWith(color: AppColor.white),
            ),
            _button(Icons.remove, widget.onDecrease),
          ]),
          Expanded(
            child: GestureDetector(
              onDoubleTap: () => _toggle(-1),
              onLongPress: () => _toggle(1),
              child: Container(
                padding: EdgeInsets.all(9.r),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 86.w,
                      height: double.infinity,
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: AppColor.grey50,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: ProductImage(url: product.imageUrl),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyles.rMedium14,
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyles.pMedium14,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          _panel(side == -1, AppColor.red, EdgeInsets.only(left: 10.w), [
            _button(Icons.delete_outline, widget.onRemove),
          ]),
        ],
      ),
    );
  }

  // FittedBox بيمنع الـ overflow أثناء الحركة وعلى الشاشات الصغيرة
  Widget _panel(
    bool isOpen,
    Color color,
    EdgeInsets gap,
    List<Widget> children,
  ) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: isOpen ? 58.w : 0,
      height: double.infinity,
      margin: isOpen ? gap : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final child in children)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: child,
              ),
          ],
        ),
      ),
    );
  }

  Widget _button(IconData icon, VoidCallback onTap) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(4.r),
          child: Icon(icon, size: 20.r, color: AppColor.white),
        ),
      );
}
