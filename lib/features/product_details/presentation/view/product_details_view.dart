import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/app_button.dart';
import '../../../../core/widget/screen_header.dart';
import '../../../my_cart/data/service/cart_service.dart';
import '../../../my_cart/presentation/view/my_cart_view.dart';
import '../../../products/data/model/product_model.dart';
import '../widget/product_stage.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({
    super.key,
    required this.products,
    this.initialIndex = 0,
  });

  final List<ProductModel> products;
  final int initialIndex;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  late int _index = widget.initialIndex;
  bool _expanded = false;
  bool _favorite = false;

  void _select(int i) => setState(() {
        _index = i % widget.products.length;
        _expanded = false;
      });

  @override
  Widget build(BuildContext context) {
    final product = widget.products[_index];
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(title: 'T-shirt Shop', action: _cartButton()),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                children: [
                  SizedBox(height: 24.h),
                  Text(product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.rBold32.copyWith(fontSize: 26.sp)),
                  SizedBox(height: 8.h),
                  Text(product.category,
                      style: TextStyles.rMedium16
                          .copyWith(color: AppColor.grey600)),
                  SizedBox(height: 8.h),
                  Text('\$${product.price.toStringAsFixed(2)}',
                      style: TextStyles.pMedium16.copyWith(
                          fontSize: 24.sp, fontWeight: FontWeight.w600)),
                  ProductStage(
                    image: product.image,
                    onPrevious: () => _select(_index - 1),
                    onNext: () => _select(_index + 1),
                  ),
                  SizedBox(height: 28.h),
                  _thumbnails(),
                  SizedBox(height: 32.h),
                  Text(product.description,
                      maxLines: _expanded ? null : 4,
                      overflow: _expanded ? null : TextOverflow.ellipsis,
                      style: TextStyles.pRegular16
                          .copyWith(fontSize: 14.sp, height: 1.45)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => setState(() => _expanded = !_expanded),
                      child: Text(_expanded ? 'Read Less' : 'Read More',
                          style: TextStyles.pMedium14
                              .copyWith(color: AppColor.primary)),
                    ),
                  ),
                ],
              ),
            ),
            _bottomBar(product),
          ],
        ),
      ),
    );
  }

  Widget _cartButton() => GestureDetector(
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const MyCartView())),
        child: ValueListenableBuilder(
          valueListenable: CartService.items,
          builder: (context, items, _) => Badge(
            isLabelVisible: items.isNotEmpty,
            smallSize: 8.r,
            backgroundColor: AppColor.red,
            child: CircleAvatar(
              radius: 22.r,
              backgroundColor: AppColor.white,
              child: Icon(Icons.shopping_bag_outlined,
                  size: 24.r, color: AppColor.grey900),
            ),
          ),
        ),
      );

  Widget _thumbnails() => SizedBox(
        height: 56.r,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: widget.products.length,
          separatorBuilder: (_, __) => SizedBox(width: 14.w),
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => _select(i),
            child: Container(
              width: 56.r,
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Image.network(widget.products[i].image,
                  fit: BoxFit.contain),
            ),
          ),
        ),
      );

  Widget _bottomBar(ProductModel product) => Padding(
        padding: EdgeInsets.fromLTRB(48.w, 12.h, 27.w, 24.h),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => setState(() => _favorite = !_favorite),
              child: CircleAvatar(
                radius: 26.r,
                backgroundColor: AppColor.grey100,
                child: Icon(
                  _favorite ? Icons.favorite : Icons.favorite_border,
                  color: _favorite ? AppColor.coral : AppColor.grey900,
                  size: 24.r,
                ),
              ),
            ),
            SizedBox(width: 40.w),
            Expanded(
              child: AppButton(
                text: 'Add To Cart',
                icon: Icon(Icons.shopping_bag_outlined, size: 22.r),
                onPressed: () => CartService.add(product),
              ),
            ),
          ],
        ),
      );
}


