import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/session/session.dart';
import '../../domain/entities/attribute_selection.dart';
import '../../domain/entities/product_details.dart';
import '../../product_injection.dart';

part 'product_providers.g.dart';

class ProductViewState {
  const ProductViewState({
    required this.product,
    required this.offer,
    required this.selected,
    this.quantity = 1,
    this.updating = false,
    this.offerError,
  });

  final ProductDetails product;
  final ProductOffer offer;

  /// Chosen value ids by attribute id.
  final Map<int, Set<int>> selected;
  final int quantity;
  final bool updating;

  /// Set when the price for the current selection could not be fetched.
  final Failure? offerError;

  List<AttributeSelection> get selection => [
    for (final entry in selected.entries)
      if (entry.value.isNotEmpty)
        AttributeSelection(
          attributeId: entry.key,
          valueIds: entry.value.toList(),
        ),
  ];

  bool get canBuy =>
      !product.disableBuyButton &&
      product.shoppingCartEnabled &&
      offer.isAvailable &&
      offer.isSelectionComplete &&
      !updating &&
      offerError == null;

  ProductViewState copyWith({
    ProductOffer? offer,
    Map<int, Set<int>>? selected,
    int? quantity,
    bool? updating,
    Failure? offerError,
    bool clearError = false,
  }) => ProductViewState(
    product: product,
    offer: offer ?? this.offer,
    selected: selected ?? this.selected,
    quantity: quantity ?? this.quantity,
    updating: updating ?? this.updating,
    offerError: clearError ? null : offerError ?? this.offerError,
  );
}

@riverpod
class ProductController extends _$ProductController {
  var _request = 0;

  @override
  Future<ProductViewState> build(int productId) async {
    ref.watch(sessionProvider);
    final (product, offer) = await ref
        .watch(productRepositoryProvider)
        .getProduct(productId);
    return ProductViewState(
      product: product,
      offer: offer,
      selected: {
        for (final attribute in product.attributes)
          attribute.id: {
            for (final value in attribute.values)
              if (value.isPreSelected) value.id,
          },
      },
      quantity: product.orderMinimumQuantity,
    );
  }

  Future<void> select(ProductAttribute attribute, int valueId) async {
    final current = state.value;
    if (current == null) return;
    final values = {...?current.selected[attribute.id]};
    if (attribute.isMultiple) {
      values.contains(valueId) ? values.remove(valueId) : values.add(valueId);
    } else {
      final again = values.contains(valueId) && values.length == 1;
      if (again && attribute.isRequired) return;
      values.clear();
      if (!again) values.add(valueId);
    }
    state = AsyncData(
      current.copyWith(selected: {...current.selected, attribute.id: values}),
    );
    await reprice();
  }

  Future<void> reprice() async {
    final current = state.value;
    if (current == null) return;
    final request = ++_request;
    state = AsyncData(current.copyWith(updating: true, clearError: true));
    try {
      final offer = await ref
          .read(productRepositoryProvider)
          .getOffer(productId, current.selection);
      // Only the answer for the latest selection counts.
      if (!ref.mounted || request != _request) return;
      state = AsyncData(state.value!.copyWith(offer: offer, updating: false));
    } catch (error) {
      if (!ref.mounted || request != _request) return;
      state = AsyncData(
        state.value!.copyWith(updating: false, offerError: mapToFailure(error)),
      );
    }
  }

  void setQuantity(int quantity) {
    final current = state.value;
    if (current == null) return;
    final min = current.product.orderMinimumQuantity;
    final max = current.product.orderMaximumQuantity ?? 10000;
    state = AsyncData(
      current.copyWith(quantity: quantity.clamp(min, max < min ? min : max)),
    );
  }
}
