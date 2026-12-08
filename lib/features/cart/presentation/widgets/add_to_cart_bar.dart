import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/quantity_stepper.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../../product/presentation/providers/product_providers.dart';
import '../providers/cart_providers.dart';

/// Quantity and "Add to cart" at the bottom of the product page.
class AddToCartBar extends ConsumerStatefulWidget {
  const AddToCartBar({super.key, required this.state});

  final ProductViewState state;

  @override
  ConsumerState<AddToCartBar> createState() => _AddToCartBarState();
}

class _AddToCartBarState extends ConsumerState<AddToCartBar> {
  var _busy = false;

  Future<void> _add() async {
    final state = widget.state;
    final router = GoRouter.of(context);
    setState(() => _busy = true);
    try {
      final message = await ref
          .read(cartControllerProvider.notifier)
          .add(state.product.id, state.quantity, state.selection);
      if (!mounted) return;
      showMessage(
        context,
        message.isEmpty ? 'Added to your cart' : message,
        action: SnackBarAction(
          label: 'View cart',
          onPressed: () => router.go(Routes.cart),
        ),
      );
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final product = state.product;
    if (!ref.watch(cartOnProvider) || !product.shoppingCartEnabled) {
      return const SizedBox.shrink();
    }
    return BottomActionBar(
      child: Row(
        children: [
          QuantityStepper(
            value: state.quantity,
            min: product.orderMinimumQuantity,
            max: product.orderMaximumQuantity,
            onChanged: ref
                .read(productControllerProvider(product.id).notifier)
                .setQuantity,
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: SubmitButton(
              label: !state.offer.isAvailable
                  ? 'Out of stock'
                  : !state.offer.isSelectionComplete
                  ? 'Choose options'
                  : 'Add to cart',
              icon: Icons.add_shopping_cart,
              busy: _busy,
              onPressed: state.canBuy ? _add : null,
            ),
          ),
        ],
      ),
    );
  }
}
