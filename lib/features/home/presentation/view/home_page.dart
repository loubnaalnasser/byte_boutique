import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/services/get_all_products_service.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_font.dart';
import '../../../../core/widget/cart_snackbar.dart';
import '../../../../core/widget/custom_bottom_navigation_bar.dart';
import '../../../favorites/data/favorites_store.dart';
import '../../../my_cart/data/cart_store.dart';
import '../../../notifications/presentation/view/notifications_page.dart';
import '../../../product_details/presentation/view/product_details_page.dart';
import '../../../products/data/model/product_mapper.dart';
import '../../../products/data/model/product_model2.dart';
import '../../../profile/presentation/view/profile_page.dart';
import '../../../search/presentation/view/search_page.dart';
import '../widget/category_item.dart';
import '../widget/home_header.dart';
import '../widget/new_arrivals_banner.dart';
import '../widget/popular_products.dart';
import '../widget/section_header.dart';
import 'new_arrivals_offers_page.dart';
import 'see_all_products_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCategoryIndex = 0;
  List<String> categories = [];

  final GetAllProductsService _productsService = GetAllProductsService();

  List<ProductModel2> _allProducts = const [];
  List<ProductModel2> _visibleProducts = const [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    FavoritesStore.load();
    _loadProducts();
  }

  List<ProductModel2> _productsForCategory(
    List<ProductModel2> products,
    String category,
  ) {
    final target = category.trim().toLowerCase();
    return products
        .where((p) => p.category.trim().toLowerCase() == target)
        .toList();
  }

  Future<void> _loadProducts() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final products = await _productsService.getAllProducts();
    if (!mounted) return;

    if (products == null) {
      setState(() {
        _isLoading = false;
        _error = 'تعذر تحميل المنتجات، حاولي مرة أخرى';
      });
      return;
    }

    final uniqueCategories = products
        .map((p) => p.category.trim())
        .where((c) => c.isNotEmpty)
        .toSet()
        .toList();

    setState(() {
      _allProducts = products;
      categories = uniqueCategories;
      selectedCategoryIndex = 0;
      _visibleProducts = uniqueCategories.isEmpty
          ? const []
          : _productsForCategory(products, uniqueCategories[0]);
      _isLoading = false;
    });
  }

  void _selectCategory(int index) {
    setState(() {
      selectedCategoryIndex = index;
      _visibleProducts = _productsForCategory(_allProducts, categories[index]);
    });
  }

  void _openSeeAllProducts() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SeeAllProductsPage(title: 'All Products'),
      ),
    );
  }

  void _openOffersPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NewArrivalsOffersPage()),
    );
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

            return SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 32 * s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 7 * s),
                  HomeHeader(
                    onMenuTap: () => Navigator.pushNamed(context, '/menu'),
                    onCartTap: () => Navigator.pushNamed(context, '/cart'),
                  ),
                  SizedBox(height: 22 * s),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const SearchPage(),
                                ),
                              );
                            },
                            child: Container(
                              height: 52 * s,
                              padding: EdgeInsets.only(
                                left: 26 * s,
                                right: 16 * s,
                              ),
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                borderRadius: BorderRadius.circular(14 * s),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 4 * s,
                                    offset: Offset(0, 4 * s),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/search.svg',
                                    width: 20 * s,
                                    height: 20 * s,
                                  ),
                                  SizedBox(width: 12 * s),
                                  Expanded(
                                    child: Text(
                                      'Looking for ......',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: AppColor.grey700,
                                        fontFamily: AppFont.poppins,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12 * s,
                                        height: 20 / 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 14 * s),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 52 * s,
                            height: 52 * s,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColor.primary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.06),
                                  blurRadius: 4 * s,
                                  offset: Offset(0, 4 * s),
                                ),
                              ],
                            ),
                            child: SvgPicture.asset(
                              'assets/icons/filter.svg',
                              width: 22 * s,
                              height: 22 * s,
                              colorFilter: const ColorFilter.mode(
                                AppColor.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24 * s),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Select Category',
                      style: TextStyle(
                        color: AppColor.grey900,
                        fontFamily: AppFont.raleway,
                        fontWeight: FontWeight.w600,
                        fontSize: 16 * s,
                        height: 1.0,
                      ),
                    ),
                  ),
                  SizedBox(height: 16 * s),
                  if (categories.isNotEmpty)
                    SizedBox(
                      height: 40 * s,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: categories.length,
                        separatorBuilder: (_, __) => SizedBox(width: 10 * s),
                        itemBuilder: (context, i) {
                          return SizedBox(
                            width: 145 * s,
                            child: CategoryItem(
                              label: categories[i],
                              isSelected: selectedCategoryIndex == i,
                              onTap: () => _selectCategory(i),
                            ),
                          );
                        },
                      ),
                    ),
                  SizedBox(height: 24 * s),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SectionHeader(
                      title: 'Popular T-shirt',
                      onSeeAll: _openSeeAllProducts,
                    ),
                  ),
                  SizedBox(height: 12 * s),
                  ValueListenableBuilder<Set<int>>(
                    valueListenable: FavoritesStore.ids,
                    builder: (context, favoriteIds, _) {
                      return _buildPopularSection(favoriteIds, s);
                    },
                  ),
                  SizedBox(height: 24 * s),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SectionHeader(
                      title: 'New Arrivals',
                      semiBoldTitle: true,
                      onSeeAll: _openOffersPage,
                    ),
                  ),
                  SizedBox(height: 24 * s),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 385),
                        child: NewArrivalsBanner(onTap: _openOffersPage),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context, 0),
    );
  }

  Widget _buildBottomBar(BuildContext context, int currentIndex) {
    final navigator = Navigator.of(context);
    return AppBottomNavBar(
      currentIndex: currentIndex,
      onTap: (index) {
        if (index == currentIndex) return;
        switch (index) {
          case 0:
            navigator.maybePop();
            return;
          case 1:
            navigator.pushNamed('/favorite');
            return;
          case 2:
            navigator.push(
              MaterialPageRoute(builder: (_) => const NotificationsPage()),
            );
            return;
          case 3:
          case 3:
            navigator.push(
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
            return;
        }
      },
      onCartTap: () => navigator.pushNamed('/cart'),
    );
  }

  Widget _buildPopularSection(Set<int> favoriteIds, double s) {
    if (_isLoading) {
      return SizedBox(
        height: 199 * s,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return SizedBox(
        height: 199 * s,
        child: Center(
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
        ),
      );
    }

    if (_visibleProducts.isEmpty) {
      return SizedBox(
        height: 199 * s,
        child: Center(
          child: Text(
            'لا توجد منتجات في هذه الفئة',
            style: TextStyle(
              color: AppColor.grey600,
              fontFamily: AppFont.poppins,
              fontSize: 14 * s,
            ),
          ),
        ),
      );
    }

    return PopularProducts(
      products: _visibleProducts,
      favoriteIds: favoriteIds,
      onProductTap: (p) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsPage(
              product: p.toDetailsModel(),
              isFavorite: favoriteIds.contains(p.id),
            ),
          ),
        );
      },
      onFavoriteTap: (p) => FavoritesStore.toggle(p.id),
      onAddToCart: (p) {
        CartStore.add(p);
        showAddedToCartSnackBar(context, p.title);
      },
    );
  }
}
