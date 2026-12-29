import '../../../product_details/data/model/product.dart';
import 'product_model2.dart';

extension ProductModel2Mapper on ProductModel2 {
  ProductModel toDetailsModel({bool isBestSeller = true}) {
    return ProductModel(
      id: id,
      title: title,
      price: price,
      description: description,
      category: category,
      imageUrl: image,
      ratingRate: rating.rate,
      ratingCount: rating.count,
      isBestSeller: isBestSeller,
    );
  }
}
