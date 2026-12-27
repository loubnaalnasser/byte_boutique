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
  double drag = 0;

  void _onDragEnd(DragEndDetails _) {
    if (drag.abs() < 30) return;
    final direction = drag > 0 ? 1 : -1;
    setState(() => side = (side + direction).clamp(-1, 1));
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.item.product;
    return SizedBox(
      height: 104.h,
      child: Stack(
        children: [
          if (side == 1)
            _panel(Alignment.centerLeft, AppColor.primary, [
              _button(Icons.add, widget.onIncrease),
              Text(
                '${widget.item.quantity}',
                style: TextStyles.rMedium14.copyWith(color: AppColor.white),
              ),
              _button(Icons.remove, widget.onDecrease),
            ]),
          if (side == -1)
            _panel(Alignment.centerRight, AppColor.red, [
              _button(Icons.delete_outline, widget.onRemove),
            ]),
          AnimatedPadding(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.only(
              left: side == 1 ? 68.w : 0,
              right: side == -1 ? 68.w : 0,
            ),
            child: GestureDetector(
              onHorizontalDragStart: (_) => drag = 0,
              onHorizontalDragUpdate: (d) => drag += d.delta.dx,
              onHorizontalDragEnd: _onDragEnd,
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
        ],
      ),
    );
  }

  Widget _panel(Alignment alignment, Color color, List<Widget> children) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 58.w,
        height: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: children,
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
