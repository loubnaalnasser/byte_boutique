import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/services/get_all_products_service.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../core/widget/custom_back_button.dart';
import '../../../favorites/data/favorites_store.dart';
import '../../../my_cart/data/cart_store.dart';
import '../../../product_details/presentation/view/product_details_page.dart';
import '../../../products/data/model/product_mapper.dart';
import '../../../products/data/model/product_model2.dart';
import '../widget/search_history_item.dart';
import '../widget/search_results.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final GetAllProductsService _productsService = GetAllProductsService();

  Timer? _debounce;
  int _requestId = 0;

  // TODO: لاحقاً مصدر السجل المعتمد (SharedPreferences / Service)
  List<String> _history = [
    'New T-Shirt',
    'Top T-shirt',
    'Programmer',
    'Shirt',
    'Black Shirt',
    'White Shirt',
  ];

  List<ProductModel2> _allProducts = const [];
  bool _productsLoaded = false;

  List<ProductModel2> _results = const [];
  bool _showResults = false;
  bool _isSearching = false;
  String? _searchError;

  @override
  void initState() {
    super.initState();
    FavoritesStore.load();
    _preloadProducts();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  Future<void> _preloadProducts() async {
    final products = await _productsService.getAllProducts();
    if (!mounted || products == null) return;
    setState(() {
      _allProducts = products;
      _productsLoaded = true;
    });
  }

  Future<bool> _ensureProductsLoaded() async {
    if (_productsLoaded) return true;
    final products = await _productsService.getAllProducts();
    if (!mounted || products == null) return false;
    setState(() {
      _allProducts = products;
      _productsLoaded = true;
    });
    return true;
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
        _isSearching = false;
        _searchError = null;
      });
      return;
    }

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

    setState(() {
      _isSearching = true;
      _searchError = null;
      _showResults = true;
    });

    final loaded = await _ensureProductsLoaded();
    if (currentId != _requestId || !mounted) return;

    if (!loaded) {
      setState(() {
        _isSearching = false;
        _results = const [];
        _searchError = 'تعذر تحميل المنتجات، حاولي مرة أخرى';
      });
      return;
    }

    final q = query.trim().toLowerCase();
    final results = _allProducts.where((p) {
      return p.title.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q) ||
          p.description.toLowerCase().contains(q);
    }).toList();

    setState(() {
      _results = results;
      _isSearching = false;
    });
  }

  void _onTapHistory(String value) {
    _controller.text = value;
    _controller.selection = TextSelection.collapsed(offset: value.length);
    _debounce?.cancel();
    _performSearch(value);
  }

  void _onCancel() {
    // TODO: تأكيد سلوك Cancel مع الفريق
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
            SizedBox(height: 8.h),

            // Top Bar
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

            // Search Field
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
                    SizedBox(width: 6.w),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        // TODO: تأكيد وظيفة الميكروفون مع الفريق
                      },
                      child: SvgPicture.asset(
                        'assets/icons/mike.svg',
                        width: 26.w,
                        height: 24.h,
                        colorFilter: const ColorFilter.mode(
                          AppColor.grey600,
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
                    ? _buildSearchResultsBody()
                    : _buildHistoryList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shirt',
          style: TextStyles.rMedium16.copyWith(fontSize: 18.sp, height: 1.22),
        ),
        SizedBox(height: 16.h),
        if (_history.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 24.h),
            child: Center(
              child: Text(
                'No recent searches',
                style: TextStyles.rMedium14.copyWith(color: AppColor.grey500),
              ),
            ),
          )
        else
          for (var i = 0; i < _history.length; i++) ...[
            SearchHistoryItem(
              text: _history[i],
              onTap: () => _onTapHistory(_history[i]),
            ),
            if (i != _history.length - 1) SizedBox(height: 18.h),
          ],
      ],
    );
  }

  Widget _buildSearchResultsBody() {
    if (_isSearching) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_searchError != null) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _searchError!,
                style: TextStyles.pMedium14.copyWith(color: AppColor.grey600),
              ),
              SizedBox(height: 8.h),
              TextButton(
                onPressed: () => _performSearch(_controller.text),
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    return SearchResults(
      products: _results,
      onProductTap: (p) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsPage(
              product: p.toDetailsModel(),
              isFavorite: FavoritesStore.ids.value.contains(p.id),
            ),
          ),
        );
      },
      onAddToCart: (p) => CartStore.add(p),
    );
  }
}
