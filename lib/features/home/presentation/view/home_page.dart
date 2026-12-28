import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/custom_bottom_navigation_bar.dart';
import '../../../notifications/presentation/view/notifications_page.dart';
import '../../../product_details/presentation/view/product_details_page.dart';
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

  // TODO: استبدال الحالة المحلية بمصدر المفضلة المشترك (FavouritesCubit/Provider)
  final Set<int> _favoriteIds = {2};

  // TODO(API): لاحقاً تُستبدل ببيانات الـ API (FakeStoreAPI)
  final List<ProductModel> mockProducts = const [
    ProductModel(
      id: 1,
      title: 'programmer T-shirt',
      price: 150.00,
      imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
    ),
    ProductModel(
      id: 2,
      title: 'programmer T-shirt',
      price: 752.00,
      imageUrl:
          'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
    ),
  ];

  void _toggleFavorite(ProductModel product) {
    setState(() {
      if (_favoriteIds.contains(product.id)) {
        _favoriteIds.remove(product.id);
      } else {
        _favoriteIds.add(product.id);
      }
    });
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
                        onTap: () {
                          setState(() => selectedCategoryIndex = i);
                          // TODO(API): فلترة المنتجات حسب الفئة عند ربط الـ API
                        },
                      ),
                    ],
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              // 4) Popular T-shirt
              SectionHeader(title: 'Popular T-shirt', onSeeAll: () {}),
              SizedBox(height: 10.h),
              PopularProducts(
                products: mockProducts,
                favoriteIds: _favoriteIds,
                onProductTap: (p) => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailsPage(
                      product: p,
                      isFavorite: _favoriteIds.contains(p.id),
                    ),
                  ),
                ),

                onFavoriteTap: _toggleFavorite,
                onAddToCart: (p) {
                  // TODO: ربط الإضافة بمصدر السلة المشترك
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
}
