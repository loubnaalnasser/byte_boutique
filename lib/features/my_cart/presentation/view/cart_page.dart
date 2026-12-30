import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/add_removed_cart_snackbar.dart';
import '../../../../core/widget/screen_header.dart';
import '../../data/cart_store.dart';
import '../../data/model/cart_item_model.dart';
import '../widget/cart_item_card.dart';
import '../widget/cart_summary.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void removeItem(int id) {
    CartStore.remove(id);
    SnackbarAboutCart.showRemovedFromCartSnackBar(context);
  }

  void checkout() {
    CartStore.clear();
    SnackbarAboutCart.showCheckoutSnackBar(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: ValueListenableBuilder<List<CartItemModel>>(
          valueListenable: CartStore.items,
          builder: (context, items, _) {
            final subtotal = items.fold(0.0, (sum, item) => sum + item.total);
            return Column(
              children: [
                const ScreenHeader(title: 'My Cart'),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.all(20.r),
                    itemCount: items.length + 1,
                    separatorBuilder: (_, __) => SizedBox(height: 14.h),
                    itemBuilder: (_, i) {
                      if (i == 0) {
                        return Text(
                          '${items.length} Item',
                          style: TextStyles.pMedium16,
                        );
                      }
                      final item = items[i - 1];
                      final id = item.product.id;
                      return CartItemCard(
                        key: ValueKey(id),
                        item: item,
                        onIncrease: () => CartStore.changeQuantity(id, 1),
                        onDecrease: () => CartStore.changeQuantity(id, -1),
                        onRemove: () => removeItem(id),
                      );
                    },
                  ),
                ),
                CartSummary(
                  subtotal: subtotal,
                  delivery: items.isEmpty ? 0 : 60.20,
                  onCheckout: items.isEmpty ? null : checkout,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
