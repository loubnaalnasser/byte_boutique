import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/screen_header.dart';
import '../../../../core/widget/custom_bottom_navigation_bar.dart';
import '../../../../core/services/get_all_products_service.dart';
import '../../../product_details/presentation/widget/load_error.dart';
import '../../../products/data/model/product_model2.dart';
import '../../data/favorites_store.dart';
import '../widget/favorite_card.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final _service = GetAllProductsService();
  List<ProductModel2>? products;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    setState(() => isLoading = true);
    await FavoritesStore.load();
    final result = await _service.getAllProducts();
    if (!mounted) return;
    setState(() {
      products = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'Favourite',
              action: CircleAvatar(
                radius: 22.r,
                backgroundColor: AppColor.white,
                child: SvgPicture.asset(
                  'assets/icons/heart.svg',
                  width: 22.r,
                  height: 22.r,
                ),
              ),
            ),
            Expanded(child: _content()),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.popUntil(
              context,
              (route) => route.settings.name == '/home' || route.isFirst,
            );
          }
          if (index == 2) Navigator.pushNamed(context, '/notifications');
          if (index == 3) Navigator.pushNamed(context, '/profile');
        },
        onCartTap: () => Navigator.pushNamed(context, '/cart'),
      ),
    );
  }

  Widget _content() {
    if (isLoading) return const Center(child: CircularProgressIndicator());
    final all = products;
    if (all == null) return LoadError(onRetry: loadProducts);

    return ValueListenableBuilder<Set<int>>(
      valueListenable: FavoritesStore.ids,
      builder: (context, ids, _) {
        final favorites = all.where((p) => ids.contains(p.id)).toList();
        if (favorites.isEmpty) {
          return Center(
            child: Text('No favourites yet', style: TextStyles.rMedium16),
          );
        }
        return GridView.builder(
          padding: EdgeInsets.all(20.r),
          itemCount: favorites.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 209.h,
            crossAxisSpacing: 20.w,
            mainAxisSpacing: 20.h,
          ),
          itemBuilder: (context, index) {
            final product = favorites[index];
            return FavoriteCard(
              key: ValueKey(product.id),
              item: product,
              onTap: () => Navigator.pushNamed(
                context,
                '/product',
                arguments: product.id,
              ),
              onFavoriteTap: () => FavoritesStore.toggle(product.id),
            );
          },
        );
      },
    );
  }
}
