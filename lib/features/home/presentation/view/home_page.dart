import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/services/get_all_products_service.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/custom_bottom_navigation_bar.dart';

import '../../../favorites/data/favorites_store.dart';
import '../../../my_cart/data/cart_store.dart';
import '../../../notifications/presentation/view/notifications_page.dart';
import '../../../product_details/presentation/view/product_details_page.dart';
import '../../../products/data/model/product_mapper.dart';
import '../../../products/data/model/product_model2.dart';
import '../../../search/presentation/view/search_page.dart';
import '../widget/category_item.dart';
import '../widget/home_header.dart';
import '../widget/new_arrivals_banner.dart';
import '../widget/popular_products.dart';
import '../widget/section_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCategoryIndex = 0;
  int currentTabIndex = 0;
  final List<String> categories = ['man', 'woman', 'child'];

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

    setState(() {
      _allProducts = products;
      _visibleProducts = _filterByCategory(
        products,
        categories[selectedCategoryIndex],
      );
      _isLoading = false;
    });
  }

  List<ProductModel2> _filterByCategory(
    List<ProductModel2> products,
    String uiCategory,
  ) {
    final cat = uiCategory.toLowerCase();

    if (cat == 'man') {
      return products
          .where((p) => p.category.toLowerCase().contains('men'))
          .toList();
    }
    if (cat == 'woman') {
      return products
          .where((p) => p.category.toLowerCase().contains('women'))
          .toList();
    }
    // FakeStoreAPI ما فيه فئة child
    if (cat == 'child') return const [];

    return products;
  }

  void _selectCategory(int index) {
    setState(() {
      selectedCategoryIndex = index;
      _visibleProducts = _filterByCategory(_allProducts, categories[index]);
    });
  }

  void _toggleFavorite(ProductModel2 product) {
    FavoritesStore.toggle(product.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey50,
      extendBody: false,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 32.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 7.h),

              // 1) رأس الصفحة
              HomeHeader(
                onMenuTap: () => Navigator.pushNamed(context, '/menu'),
                onCartTap: () => Navigator.pushNamed(context, '/cart'),
              ),

              SizedBox(height: 22.h),

              // 2) حقل البحث + زر الفلترة
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                          height: 52.h,
                          padding: EdgeInsets.only(left: 26.w, right: 16.w),
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(14.r),
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.black.withOpacity(0.04),
                                blurRadius: 4.r,
                                offset: Offset(0, 4.h),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/search.svg',
                                width: 20.r,
                                height: 20.r,
                              ),
                              SizedBox(width: 12.w),
                              Text(
                                'Looking for ......',
                                style: TextStyles.pRegular16.copyWith(
                                  fontSize: 13.sp,
                                  color: AppColor.grey600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 14.w),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 52.r,
                        height: 52.r,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: AppColor.primary,
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/filter.svg',
                          width: 22.r,
                          height: 22.r,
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

              SizedBox(height: 24.h),

              // 3) Select Category
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text('Select Category', style: TextStyles.rMedium16),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    for (var i = 0; i < categories.length; i++) ...[
                      if (i > 0) SizedBox(width: 14.w),
                      CategoryItem(
                        label: categories[i],
                        isSelected: selectedCategoryIndex == i,
                        onTap: () => _selectCategory(i),
                      ),
                    ],
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              // 4) Popular T-shirt
              SectionHeader(title: 'Popular T-shirt', onSeeAll: () {}),
              SizedBox(height: 10.h),
              ValueListenableBuilder<Set<int>>(
                valueListenable: FavoritesStore.ids,
                builder: (context, favoriteIds, _) {
                  return _buildPopularSection(favoriteIds);
                },
              ),

              SizedBox(height: 16.h),

              SectionHeader(title: 'New Arrivals', onSeeAll: () {}),
              SizedBox(height: 20.h),
              NewArrivalsBanner(onTap: () {}),
            ],
          ),
        ),
      ),

      // الشريط السفلي المشترك
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: currentTabIndex,
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/favorite');
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotificationsPage()),
            );
          }
          if (index == 3) Navigator.pushNamed(context, '/profile');
        },
        onCartTap: () => Navigator.pushNamed(context, '/cart'),
      ),
    );
  }

  Widget _buildPopularSection(Set<int> favoriteIds) {
    if (_isLoading) {
      return SizedBox(
        height: 199.h,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return SizedBox(
        height: 199.h,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _error!,
                style: TextStyles.pMedium14.copyWith(color: AppColor.grey600),
              ),
              SizedBox(height: 8.h),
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
        height: 199.h,
        child: Center(
          child: Text(
            'لا توجد منتجات في هذه الفئة',
            style: TextStyles.pMedium14.copyWith(color: AppColor.grey600),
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
      onFavoriteTap: _toggleFavorite,
      onAddToCart: (p) => CartStore.add(p),
    );
  }
}
