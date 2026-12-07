import '../entities/attribute_selection.dart';
import '../entities/product_details.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class ProductRepository {
  Future<(ProductDetails, ProductOffer)> getProduct(int id);

  /// Reprices the product for a selection, which may be partial.
  Future<ProductOffer> getOffer(int id, List<AttributeSelection> selection);
}
