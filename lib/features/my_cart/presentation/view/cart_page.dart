import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/add_removed_cart_snackbar.dart';
import '../../../../core/widget/screen_header.dart';
import '../../../product_details/data/model/mock_details.dart';
import '../../../product_details/data/model/product.dart';
import '../../data/model/cart_item_model.dart';
import '../widget/cart_item_card.dart';
import '../widget/cart_summary.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<CartItemModel> items = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCart();
  }

  // لما يجهز الـ API بتغيّر جوا هالتابع بس
  Future<List<CartItemModel>> getCartItems() async {
    return const [
      CartItemModel(
        product: ProductModel(
          id: 3,
          title: 'Programmer T-shirt',
          price: 584.95,
          category: kMockCategory,
          description: kMockDescription,
          imageUrl: 'assets/images/png/shirt3.png',
        ),
      ),
      CartItemModel(
        product: ProductModel(
          id: 1,
          title: 'Programmer T-shirt',
          price: 94.05,
          category: kMockCategory,
          description: kMockDescription,
          imageUrl: 'assets/images/png/shirt1.png',
        ),
      ),
      CartItemModel(
        product: ProductModel(
          id: 2,
          title: 'Programmer T-shirt',
          price: 74.95,
          category: kMockCategory,
          description: kMockDescription,
          imageUrl: 'assets/images/png/shirt2.png',
        ),
      ),
    ];
  }

  Future<void> loadCart() async {
    final result = await getCartItems();
    if (!mounted) return;
    setState(() {
      items = List.of(result);
      isLoading = false;
    });
  }

  void changeQuantity(int index, int delta) {
    final quantity = items[index].quantity + delta;
    if (quantity < 1) return;
    setState(() => items[index] = items[index].copyWith(quantity: quantity));
  }

  void removeItem(int index) {
    setState(() => items.removeAt(index));
    SnackbarAboutCart.showRemovedFromCartSnackBar(context);
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = items.fold(0.0, (sum, item) => sum + item.total);
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(title: 'My Cart'),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.separated(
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
                        final index = i - 1;
                        return CartItemCard(
                          key: ValueKey(items[index].product.id),
                          item: items[index],
                          onIncrease: () => changeQuantity(index, 1),
                          onDecrease: () => changeQuantity(index, -1),
                          onRemove: () => removeItem(index),
                        );
                      },
                    ),
            ),
            CartSummary(
              subtotal: subtotal,
              delivery: items.isEmpty ? 0 : 60.20,
              onCheckout: items.isEmpty ? null : () {},
            ),
          ],
        ),
      ),
    );
  }
}
