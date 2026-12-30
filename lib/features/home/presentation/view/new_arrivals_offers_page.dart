import 'package:flutter/material.dart';

import '../../../../core/services/get_all_products_service.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';
import '../../../../core/widget/cart_snackbar.dart';
import '../../../favorites/data/favorites_store.dart';
import '../../../my_cart/data/cart_store.dart';
import '../../../product_details/presentation/view/product_details_page.dart';
import '../../../products/data/model/product_mapper.dart';
import '../../../products/data/model/product_model2.dart';
import '../widget/new_arrivals_banner.dart';
import '../widget/product_card.dart';

class NewArrivalsOffersPage extends StatefulWidget {
  const NewArrivalsOffersPage({super.key});

  @override
  State<NewArrivalsOffersPage> createState() => _NewArrivalsOffersPageState();
}

class _NewArrivalsOffersPageState extends State<NewArrivalsOffersPage> {
  final GetAllProductsService _service = GetAllProductsService();
  List<ProductModel2> _products = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    FavoritesStore.load();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    final products = await _service.getAllProducts();
    if (!mounted) return;

    if (products == null) {
      setState(() {
        _loading = false;
        _error = 'تعذر تحميل العروض، حاولي مرة أخرى';
      });
      return;
    }

    setState(() {
      _products = products;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double s =
                (constraints.maxWidth > 430 ? 430 : constraints.maxWidth) /
                375.0;
            final int columns = constraints.maxWidth >= 600 ? 3 : 2;

            return Column(
              children: [
                SizedBox(height: 8 * s),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20 * s),
                  child: SizedBox(
                    height: 44 * s,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => Navigator.maybePop(context),
                              child: Container(
                                width: 44 * s,
                                height: 44 * s,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  color: AppColor.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 14 * s,
                                  color: AppColor.grey900,
                                ),
                              ),
                            ),
                            SizedBox(width: 44 * s),
                          ],
                        ),
                        Text(
                          'Offers & Discounts',
                          style: TextStyle(
                            color: AppColor.grey900,
                            fontFamily: AppFont.raleway,
                            fontWeight: FontWeight.w600,
                            fontSize: 18 * s,
                            height: 20 / 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16 * s),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20 * s),
                  child: NewArrivalsBanner(onTap: () {}),
                ),

                SizedBox(height: 20 * s),

                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : _error != null
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _error!,
                                style: TextStyle(
                                  color: AppColor.grey600,
                                  fontFamily: AppFont.poppins,
                                  fontSize: 14 * s,
                                ),
                              ),
                              SizedBox(height: 8 * s),
                              TextButton(
                                onPressed: _loadProducts,
                                child: const Text('إعادة المحاولة'),
                              ),
                            ],
                          ),
                        )
                      : _products.isEmpty
                      ? Center(
                          child: Text(
                            'لا توجد عروض حالياً',
                            style: TextStyle(
                              color: AppColor.grey600,
                              fontFamily: AppFont.poppins,
                              fontSize: 14 * s,
                            ),
                          ),
                        )
                      : ValueListenableBuilder<Set<int>>(
                          valueListenable: FavoritesStore.ids,
                          builder: (context, favoriteIds, _) {
                            return GridView.builder(
                              padding: EdgeInsets.fromLTRB(
                                20 * s,
                                0,
                                20 * s,
                                24 * s,
                              ),
                              itemCount: _products.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: columns,
                                    crossAxisSpacing: 20 * s,
                                    mainAxisSpacing: 16 * s,
                                    childAspectRatio: 157 / 199,
                                  ),
                              itemBuilder: (context, index) {
                                final p = _products[index];
                                return ProductCardItem(
                                  item: p,
                                  isFavorite: favoriteIds.contains(p.id),
                                  discountPercent: 15,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => ProductDetailsPage(
                                          product: p.toDetailsModel(),
                                          isFavorite: favoriteIds.contains(
                                            p.id,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  onFavoriteTap: () =>
                                      FavoritesStore.toggle(p.id),
                                  onAddToCart: () {
                                    CartStore.add(p);
                                    showAddedToCartSnackBar(context, p.title);
                                  },
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
