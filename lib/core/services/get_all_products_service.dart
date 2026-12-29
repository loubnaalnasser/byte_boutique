import 'package:flutter/foundation.dart';

import '../../features/products/data/model/product_model2.dart';
import '../utils/api_constants.dart';
import 'api_client.dart';

class GetAllProductsService {
  GetAllProductsService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;
  Future<List<ProductModel2>?>? _pending;

  Future<List<ProductModel2>?> getAllProducts() =>
      _pending ??= _fetchProducts().whenComplete(() => _pending = null);

  Future<List<ProductModel2>?> _fetchProducts() async {
    try {
      final data = await _apiClient.getList(
        baseUrl: ApiConstants.fakeStoreBaseUrl,
        endpoint: ApiConstants.allProducts,
      );
      if (data == null) return null;

      final products = <ProductModel2>[];
      for (final item in data) {
        // منتج خربان ما بيوقع باقي القائمة
        try {
          final product = ProductModel2.fromJson(item as Map<String, dynamic>);
          if (product.id > 0 && product.title.trim().isNotEmpty) {
            products.add(product);
          }
        } catch (error) {
          debugPrint('Product skipped: ${error.runtimeType}');
        }
      }

      // الرد فيه عناصر بس كلها غير صالحة = خطأ
      if (data.isNotEmpty && products.isEmpty) return null;
      return products;
    } catch (error) {
      debugPrint('Get all products failed: ${error.runtimeType}');
      return null;
    }
  }
}
