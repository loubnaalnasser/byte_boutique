import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../core/widget/custom_bottom_navigation_bar.dart';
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

  final List<ProductItemMock> mockProducts = const [
    ProductItemMock(
      id: 1,
      name: 'programmer T-shirt',
      price: 150.00,
      imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
    ),
    ProductItemMock(
      id: 2,
      name: 'programmer T-shirt',
      price: 752.00,
      imageUrl:
          'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
      isFavorite: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 7.h),
              HomeHeader(onMenuTap: () {}, onCartTap: () {}),
              SizedBox(height: 22.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {},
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
                              Icon(
                                Icons.search,
                                size: 20.r,
                                color: AppColor.grey900,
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
                        width: 52.w,
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(14.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppColor.black.withOpacity(0.06),
                              blurRadius: 4.r,
                              offset: Offset(0, 4.h),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.tune,
                          color: AppColor.white,
                          size: 22.r,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text('Select Category', style: TextStyles.rMedium16),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(categories.length, (index) {
                    return CategoryItem(
                      label: categories[index],
                      isSelected: selectedCategoryIndex == index,
                      onTap: () {
                        setState(() => selectedCategoryIndex = index);
                      },
                    );
                  }),
                ),
              ),
              SizedBox(height: 20.h),
              SectionHeader(title: 'Popular T-shirt', onSeeAll: () {}),
              SizedBox(height: 10.h),
              PopularProducts(
                products: mockProducts,
                onProductTap: (p) {},
                onFavoriteTap: (p) {},
                onAddToCart: (p) {},
              ),
              SizedBox(height: 16.h),
              SectionHeader(title: 'New Arrivals', onSeeAll: () {}),
              SizedBox(height: 10.h),
              NewArrivalsBanner(onTap: () {}),
            ],
          ),
        ),
      ),

      bottomNavigationBar: AppBottomNavBar(
        currentIndex: currentTabIndex,
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/favorite');
          if (index == 3) Navigator.pushNamed(context, '/profile');
        },
        onCartTap: () => Navigator.pushNamed(context, '/cart'),
      ),
    );
  }
}
