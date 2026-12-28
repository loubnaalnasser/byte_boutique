import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/screen_header.dart';
import '../../../product_details/data/model/product.dart';
import '../../../product_details/presentation/view/product_details_page.dart';
import '../widget/favorite_card.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<ProductModel> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  // لما يجهز الـ API بتغيّر جوا هالتابع بس
  Future<List<ProductModel>> getFavorites() async {
    return const [
      ProductModel(
        id: 1,
        title: 'Programmer T-shirt',
        price: 58.7,
        imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
      ),
      ProductModel(
        id: 2,
        title: 'Programmer T-shirt',
        price: 37.8,
        imageUrl:
            'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
      ),
    ];
  }

  Future<void> loadFavorites() async {
    final result = await getFavorites();
    if (!mounted) return;
    setState(() {
      products = List.of(result);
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
                child: Icon(
                  Icons.favorite_border,
                  size: 22.r,
                  color: AppColor.grey900,
                ),
              ),
            ),
            Expanded(child: _content()),
          ],
        ),
      ),
      // bottomNavigationBar: ...
    );
  }

  Widget _content() {
    if (isLoading) return const Center(child: CircularProgressIndicator());
    if (products.isEmpty) {
      return Center(
        child: Text('No favourites yet', style: TextStyles.rMedium16),
      );
    }
    return GridView.builder(
      padding: EdgeInsets.all(20.r),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 209.h,
        crossAxisSpacing: 20.w,
        mainAxisSpacing: 20.h,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return FavoriteCard(
          key: ValueKey(product.id),
          item: product,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ProductDetailsPage(product: product, isFavorite: true),
            ),
          ),
          onFavoriteTap: () => setState(() => products.remove(product)),
        );
      },
    );
  }
}
