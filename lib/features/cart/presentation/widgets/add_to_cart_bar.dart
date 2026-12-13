import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/quantity_stepper.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../../product/domain/entities/product_details.dart';
import '../../../product/presentation/providers/product_providers.dart';
import '../providers/cart_providers.dart';
import '../../../../core/l10n/l10n.dart';

/// Quantity and "Add to cart" at the bottom of the product page.
class AddToCartBar extends ConsumerStatefulWidget {
  const AddToCartBar({super.key, required this.state, required this.slug});

  final ProductViewState state;
  final String slug;

  @override
  ConsumerState<AddToCartBar> createState() => _AddToCartBarState();
}

class _AddToCartBarState extends ConsumerState<AddToCartBar> {
  var _busy = false;

  Future<void> _add() async {
    final state = widget.state;
    final variant = state.variant;
    if (variant == null) return;
    final router = GoRouter.of(context);
    setState(() => _busy = true);
    try {
      final message = await ref
          .read(cartControllerProvider.notifier)
          .addVariant(variant.variantId, state.quantity);
      if (!mounted) return;
      showMessage(
        context,
        message.isEmpty ? context.tr(StringKeys.cartAdded) : message,
        action: SnackBarAction(
          label: context.tr(StringKeys.cartView),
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
    final variant = state.variant;
    if (!ref.watch(cartOnProvider)) {
      return const SizedBox.shrink();
    }
    return BottomActionBar(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Keeps the price in sight once the page scrolls past it.
          if (variant != null) ...[
            Row(
              children: [
                Flexible(
                  child: Text(
                    variant.priceLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.texts.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.colors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: Space.sm),
                Text(
                  '· ${variant.availabilityLabel}',
                  maxLines: 1,
                  style: context.texts.labelMedium?.copyWith(
                    color: variant.isAvailable
                        ? context.store.success
                        : context.colors.error,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
          ],
          _buyRow(state, variant),
        ],
      ),
    );
  }

  Widget _buyRow(ProductViewState state, ProductVariant? variant) => Row(
    children: [
      QuantityStepper(
        value: state.quantity,
        min: variant?.minimum ?? 1,
        max: variant?.maximum,
        onChanged: ref
            .read(productControllerProvider(widget.slug).notifier)
            .setQuantity,
      ),
      const SizedBox(width: Space.md),
      Expanded(
        child: SubmitButton(
          label: state.canBuy
              ? context.tr(StringKeys.cartAdd)
              : context.tr(StringKeys.commonOutOfStock),
          icon: Icons.add_shopping_cart,
          busy: _busy,
          onPressed: state.canBuy ? _add : null,
        ),
      ),
    ],
  );
}
