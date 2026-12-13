import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../domain/entities/product_details.dart';
import '../../product_injection.dart';
import '../../../../core/l10n/language_provider.dart';

part 'product_providers.g.dart';

class ProductViewState {
  const ProductViewState({
    required this.product,
    required this.selected,
    required this.quantity,
  });

  final ProductDetails product;

  /// Chosen option id by attribute id.
  final Map<int, int> selected;
  final int quantity;

  /// The variant made of exactly the chosen options.
  ProductVariant? get variant {
    final wanted = selected.values.toSet();
    return product.variants
        .where(
          (v) =>
              v.optionIds.length == wanted.length &&
              wanted.containsAll(v.optionIds),
        )
        .firstOrNull;
  }

  bool get canBuy => variant?.isAvailable ?? false;
}

@riverpod
class ProductController extends _$ProductController {
  @override
  Future<ProductViewState> build(String slug) async {
    ref.watch(sessionProvider);
    // The server translates this text.
    ref.watch(selectedLanguageProvider);
    final product = await ref.watch(productRepositoryProvider).getProduct(slug);
    final first =
        product.variants
            .where((v) => v.variantId == product.selectedVariantId)
            .firstOrNull ??
        product.variants.firstOrNull;
    return ProductViewState(
      product: product,
      selected: _optionsOf(product, first),
      quantity: first?.minimum ?? 1,
    );
  }

  /// Picks an option. When no variant has it together with the other choices,
  /// they move to the variant that keeps the most of them.
  void select(int attributeId, int optionId) {
    final current = state.value;
    if (current == null) return;
    var selected = {...current.selected, attributeId: optionId};
    if (_with(current, selected).variant == null) {
      int kept(ProductVariant v) =>
          v.optionIds.where(selected.values.contains).length;
      ProductVariant? nearest;
      for (final v in current.product.variants) {
        if (!v.optionIds.contains(optionId)) continue;
        if (nearest == null || kept(v) > kept(nearest)) nearest = v;
      }
      if (nearest == null) return;
      selected = _optionsOf(current.product, nearest);
    }
    state = AsyncData(_with(current, selected));
    // The new variant may have other limits.
    setQuantity(current.quantity);
  }

  void setQuantity(int quantity) {
    final current = state.value;
    if (current == null) return;
    final min = current.variant?.minimum ?? 1;
    final max = current.variant?.maximum ?? 10000;
    state = AsyncData(
      ProductViewState(
        product: current.product,
        selected: current.selected,
        quantity: quantity.clamp(min, max < min ? min : max),
      ),
    );
  }

  static ProductViewState _with(
    ProductViewState state,
    Map<int, int> selected,
  ) => ProductViewState(
    product: state.product,
    selected: selected,
    quantity: state.quantity,
  );

  static Map<int, int> _optionsOf(
    ProductDetails product,
    ProductVariant? variant,
  ) => {
    for (final option in product.options)
      for (final value in option.values)
        if (variant?.optionIds.contains(value.optionId) ?? false)
          option.attributeId: value.optionId,
  };
}
