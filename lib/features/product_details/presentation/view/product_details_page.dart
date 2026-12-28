import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/add_removed_cart_snackbar.dart';
import '../../../../core/widget/app_button.dart';
import '../../../../core/widget/bag_icon_botton.dart';
import '../../../../core/widget/custom_like.dart';
import '../../../../core/widget/screen_header.dart';
import '../../data/model/mock_details.dart';
import '../../data/model/product.dart';
import '../widget/product_showcase.dart';
import '../widget/thumbnail_list.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductModel product;
  final bool isFavorite;

  const ProductDetailsPage({
    super.key,
    required this.product,
    this.isFavorite = false,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedImage = -1; // -1 = صورة المنتج الأساسية
  bool isExpanded = false;
  late bool isFavorite = widget.isFavorite;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    // مؤقتاً، لما يرجّع الـ API عدة صور بتجي من هون
    const images = kMockThumbnails;

    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'T-shirt Shop',
              action: BagIconBotton(
                onCartTap: () {},
                hasNotificationDot: true,
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                children: [
                  _padded(Text(
                    product.name,
                    style: TextStyles.rBold32.copyWith(fontSize: 26.sp),
                  )),
                  if (product.category.isNotEmpty) ...[
                    SizedBox(height: 8.h),
                    _padded(Text(
                      product.category,
                      style: TextStyles.rMedium16
                          .copyWith(color: AppColor.grey600),
                    )),
                  ],
                  SizedBox(height: 8.h),
                  ProductShowcase(
                    price: product.price,
                    imageUrl: selectedImage < 0
                        ? product.imageUrl
                        : images[selectedImage],
                  ),
                  SizedBox(height: 24.h),
                  ThumbnailList(
                    images: images,
                    selectedIndex: selectedImage,
                    onSelected: (i) => setState(
                      () => selectedImage = selectedImage == i ? -1 : i,
                    ),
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
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26.r,
                    backgroundColor: AppColor.grey100,
                    child: CustomLike(
                      key: ValueKey(product.id),
                      isLiked: isFavorite,
                      activeColor: AppColor.productRed,
                      inactiveColor: AppColor.grey900,
                      onTap: () => isFavorite = !isFavorite,
                    ),
                  ),
                  SizedBox(width: 30.w),
                  Expanded(
                    child: AppButton(
                      text: 'Add To Cart',
                      icon: Icon(Icons.shopping_bag_outlined, size: 22.r),
                      onPressed: () =>
                          SnackbarAboutCart.showAddToCartSnackBar(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _padded(Widget child) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: child,
      );
}
