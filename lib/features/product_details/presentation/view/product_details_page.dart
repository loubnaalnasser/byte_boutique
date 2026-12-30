import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/add_removed_cart_snackbar.dart';
import '../../../../core/widget/app_button.dart';
import '../../../../core/widget/bag_icon_botton.dart';
import '../../../../core/widget/custom_like.dart';
import '../../../../core/widget/screen_header.dart';
import '../../../../core/services/get_product_by_id_service.dart';
import '../../../favorites/data/favorites_store.dart';
import '../../../my_cart/data/cart_store.dart';
import '../../../products/data/model/product_model2.dart';
import '../../data/model/product.dart';
import '../widget/load_error.dart';
import '../widget/product_showcase.dart';
import '../widget/thumbnail_list.dart';

class ProductDetailsPage extends StatefulWidget {
  /// الهوم بيبعت product، ومنه مناخد الـ id بس
  final ProductModel? product;
  final int? productId;

  /// باقية حتى ما ينكسر كود الهوم، الحالة الفعلية من FavoritesStore
  final bool isFavorite;

  const ProductDetailsPage({
    super.key,
    this.product,
    this.productId,
    this.isFavorite = false,
  }) : assert(product != null || productId != null);

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  final _service = GetProductByIdService();
  ProductModel2? product;
  bool isLoading = true;
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    FavoritesStore.load();
    loadProduct();
  }

  Future<void> loadProduct() async {
    setState(() => isLoading = true);
    final result = await _service.getProductById(
      widget.productId ?? widget.product!.id,
    );
    if (!mounted) return;
    setState(() {
      product = result;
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
              title: 'T-shirt Shop',
              action: BagIconBotton(
                onCartTap: () => Navigator.pushNamed(context, '/cart'),
                hasNotificationDot: true,
              ),
            ),
            Expanded(child: _content()),
          ],
        ),
      ),
    );
  }

  Widget _content() {
    if (isLoading) return const Center(child: CircularProgressIndicator());
    final product = this.product;
    if (product == null) return LoadError(onRetry: loadProduct);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            children: [
              _padded(Text(
                product.title,
                style: TextStyles.rBold32.copyWith(fontSize: 26.sp),
              )),
              if (product.category.isNotEmpty) ...[
                SizedBox(height: 8.h),
                _padded(Text(
                  _capitalizeWords(product.category),
                  style: TextStyles.rMedium16
                      .copyWith(color: AppColor.grey600),
                )),
              ],
              SizedBox(height: 8.h),
              ProductShowcase(
                price: product.price,
                imageUrl: product.image,
              ),
              SizedBox(height: 24.h),
              ThumbnailList(
                images: [product.image],
                selectedIndex: 0,
                onSelected: (_) {},
              ),
              SizedBox(height: 24.h),
              _padded(Text(
                product.description,
                maxLines: isExpanded ? null : 3,
                overflow: isExpanded ? null : TextOverflow.ellipsis,
                style: TextStyles.pRegular12
                    .copyWith(color: AppColor.grey600, height: 1.8),
              )),
              _padded(Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () =>
                      setState(() => isExpanded = !isExpanded),
                  child: Text(
                    isExpanded ? 'Read Less' : 'Read More',
                    style: TextStyles.pMedium14
                        .copyWith(color: AppColor.primary),
                  ),
                ),
              )),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(48.w, 8.h, 27.w, 20.h),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26.r,
                backgroundColor: AppColor.grey100,
                child: ValueListenableBuilder<Set<int>>(
                  valueListenable: FavoritesStore.ids,
                  builder: (context, ids, _) {
                    final isLiked = ids.contains(product.id);
                    return CustomLike(
                      key: ValueKey('${product.id}-$isLiked'),
                      isLiked: isLiked,
                      activeColor: AppColor.productRed,
                      inactiveColor: AppColor.grey900,
                      onTap: () => FavoritesStore.toggle(product.id),
                    );
                  },
                ),
              ),
              SizedBox(width: 40.w),
              Expanded(
                child: AppButton(
                  text: 'Add To Cart',
                  icon: SvgPicture.asset(
                    'assets/icons/bag.svg',
                    width: 22.r,
                    height: 22.r,
                    colorFilter: const ColorFilter.mode(
                      AppColor.white,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: () {
                    CartStore.add(product);
                    SnackbarAboutCart.showAddToCartSnackBar(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // men's clothing -> Men's Clothing
  String _capitalizeWords(String text) => text
      .split(' ')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');

  Widget _padded(Widget child) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: child,
      );
}
