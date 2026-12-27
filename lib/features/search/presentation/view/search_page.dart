import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../core/widget/custom_back_button.dart';
import '../widget/search_history_item.dart';
import '../widget/search_results.dart';

import '../../../home/presentation/widget/popular_products.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  Timer? _debounce;
  int _requestId = 0;

  final List<String> _history = const [
    'New T-Shirt',
    'Top T-shirt',
    'Programmer',
    'Shirt',
    'Black Shirt',
    'White Shirt',
  ];

  List<ProductModel> _results = const [];
  bool _showResults = false;

  final List<ProductModel> _allProducts = const [
    ProductModel(
      id: 1,
      title: 'programmer T-shirt',
      price: 150.00,
      imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
    ),
    ProductModel(
      id: 2,
      title: 'Black Shirt',
      price: 752.00,
      imageUrl:
          'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
    ),
    ProductModel(
      id: 3,
      title: 'White Shirt',
      price: 99.00,
      imageUrl: 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
    ),
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();

    final query = value.trim();

    if (query.isEmpty) {
      _requestId++;
      setState(() {
        _showResults = false;
        _results = const [];
      });
      return;
    }

    // Debounce 300ms
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _performSearch(query);
    });
  }

  void _onSubmitted(String value) {
    _debounce?.cancel();
    final query = value.trim();
    if (query.isEmpty) return;
    _performSearch(query);
  }

  Future<void> _performSearch(String query) async {
    final currentId = ++_requestId;

    await Future.delayed(const Duration(milliseconds: 450));

    final q = query.toLowerCase();
    final filtered = _allProducts
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();

    if (currentId != _requestId || !mounted) return;

    setState(() {
      _results = filtered;
      _showResults = true;
    });
  }

  void _onTapHistory(String value) {
    _controller.text = value;
    _controller.selection = TextSelection.collapsed(offset: value.length);
    _debounce?.cancel();
    _performSearch(value);
  }

  void _onCancel() {
    Navigator.maybePop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.grey50,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.h), // ── Top Bar ──
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                height: 44.h,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomBackButton(
                          color: Colors.transparent,
                          iconColor: AppColor.grey900,
                          size: 44,
                          iconSize: 14,
                          onPressed: () => Navigator.maybePop(context),
                        ),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _onCancel,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: Text(
                              'Cancel',
                              style: TextStyles.rMedium14.copyWith(
                                color: AppColor.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text('Search', style: TextStyles.rSemiBold18),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                width: 335.w,
                height: 52.h,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.black.withOpacity(0.03),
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
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        focusNode: _focusNode,
                        onChanged: _onChanged,
                        onSubmitted: _onSubmitted,
                        textInputAction: TextInputAction.search,
                        style: TextStyles.rMedium14.copyWith(height: 1.14),
                        decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: 'Search Your Shirt',
                          hintStyle: TextStyles.rMedium14.copyWith(
                            color: AppColor.grey500,
                            height: 1.14,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 12.w),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {},
                      child: SvgPicture.asset(
                        'assets/icons/mike.svg',
                        width: 26.w,
                        height: 24.h,
                        colorFilter: const ColorFilter.mode(
                          AppColor.grey600, // #707B81 من الفيغما
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.h),

            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
                child: _showResults
                    ? SearchResults(
                        products: _results,
                        onProductTap: (p) {},
                        onAddToCart: (p) {},
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Shirt',

                            style: TextStyles.rMedium16.copyWith(
                              fontSize: 18.sp,
                              height: 1.22,
                            ),
                          ),
                          SizedBox(height: 16.h),
                          for (var i = 0; i < _history.length; i++) ...[
                            SearchHistoryItem(
                              text: _history[i],
                              onTap: () => _onTapHistory(_history[i]),
                            ),
                            if (i != _history.length - 1)
                              SizedBox(height: 18.h),
                          ],
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
