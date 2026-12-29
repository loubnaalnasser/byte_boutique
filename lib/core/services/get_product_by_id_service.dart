import 'package:flutter/foundation.dart';

import '../../features/products/data/model/product_model2.dart';
import '../utils/api_constants.dart';
import 'api_client.dart';

class GetProductByIdService {
  GetProductByIdService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<ProductModel2?> getProductById(int id) async {
    if (id <= 0) return null;
    try {
      final data = await _apiClient.get(
        baseUrl: ApiConstants.fakeStoreBaseUrl,
        endpoint: '${ApiConstants.productById}$id',
      );
      if (data == null) return null;

      final product = ProductModel2.fromJson(data);
      if (product.id != id || product.title.trim().isEmpty) {
        debugPrint('Product response missing data');
        return null;
      }
      return product;
    } catch (error) {
      debugPrint('Get product failed: ${error.runtimeType}');
      return null;
    }
  }
}
