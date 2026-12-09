import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../catalog/domain/entities/product_summary.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../providers/quick_cart_providers.dart';

/// The cart button of a product card: "+", then "− quantity +".
///
/// It shows nothing until the quantities in the cart are known.
class CardCartControl extends ConsumerWidget {
  const CardCartControl({
    super.key,
    required this.product,
    required this.onOpen,
    this.onUnavailable,
  });

  final ProductSummary product;

  /// Opens the product page, where options are chosen.
  final VoidCallback onOpen;
  final VoidCallback? onUnavailable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(cartOnProvider)) return const SizedBox.shrink();
    final id = product.id;
    final line = ref.watch(
      quickCartControllerProvider.select((value) {
        final cart = value.current;
        return cart == null
            ? null
            : (
                quantity: cart.quantityOf(id),
                hasOptions: cart.needsDetails(id),
              );
      }),
    );
    if (line == null) return const SizedBox.shrink();

    final quantity = line.quantity;
    final hasOptions = line.hasOptions || product.requiresAttributes;
    final canBuy = product.inStock && !product.disableBuyButton;
    final name = product.name;

    final Widget control;
    if (quantity == 0) {
      control = !canBuy
          ? const SizedBox.shrink()
          : IconButton.filled(
              key: const ValueKey('add'),
              tooltip: hasOptions
                  ? 'Choose options for $name'
                  : 'Add $name to cart',
              onPressed: hasOptions
                  ? onOpen
                  : () => _set(context, from: 0, to: _minimum),
              icon: const Icon(Icons.add),
            );
    } else if (hasOptions) {
      control = Tooltip(
        key: const ValueKey('count'),
        message: 'Choose options for $name',
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 40),
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            shape: const StadiumBorder(),
          ),
          onPressed: canBuy ? onOpen : null,
          icon: const Icon(Icons.shopping_cart, size: 18),
          label: Text('$quantity', semanticsLabel: '$quantity in cart'),
        ),
      );
    } else {
      final maximum = product.orderMaximumQuantity;
      final color = context.colors.onPrimary;
      final style = IconButton.styleFrom(
        foregroundColor: color,
        disabledForegroundColor: color.withValues(alpha: 0.38),
      );
      control = Material(
        key: const ValueKey('stepper'),
        color: context.colors.primary,
        shape: const StadiumBorder(),
        elevation: 2,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              style: style,
              tooltip: quantity <= _minimum
                  ? 'Remove $name from cart'
                  : 'Decrease quantity of $name',
              onPressed: () =>
                  _set(context, from: quantity, to: _below(quantity)),
              icon: const Icon(Icons.remove),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 24),
              child: Text(
                '$quantity',
                semanticsLabel: '$quantity in cart',
                textAlign: TextAlign.center,
                style: context.texts.titleSmall?.copyWith(color: color),
              ),
            ),
            IconButton(
              style: style,
              tooltip: 'Increase quantity of $name',
              onPressed: canBuy && (maximum == null || quantity < maximum)
                  ? () => _set(context, from: quantity, to: _above(quantity))
                  : null,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      );
    }

    // A tap on a disabled button must not open the product behind it.
    return GestureDetector(
      onTap: () {},
      excludeFromSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 160),
          layoutBuilder: (current, previous) => Stack(
            alignment: Alignment.centerRight,
            children: [...previous, ?current],
          ),
          child: control,
        ),
      ),
    );
  }

  int get _minimum => product.orderMinimumQuantity;

  /// One step down; below the minimum there is only "none".
  int _below(int quantity) {
    if (quantity <= _minimum) return 0;
    final maximum = product.orderMaximumQuantity;
    return maximum != null && quantity > maximum ? maximum : quantity - 1;
  }

  int _above(int quantity) => quantity < _minimum ? _minimum : quantity + 1;

  void _set(BuildContext context, {required int from, required int to}) {
    HapticFeedback.selectionClick();
    _Change(
      context: context,
      container: ProviderScope.containerOf(context, listen: false),
      messenger: ScaffoldMessenger.of(context),
      router: GoRouter.of(context),
      productId: product.id,
      onOpen: onOpen,
      onUnavailable: onUnavailable,
    ).send(to, decrease: to < from);
  }
}

/// Sends a quantity and reports the outcome. It holds what it needs, because
/// the card may have scrolled away when the server answers.
class _Change {
  const _Change({
    required this.context,
    required this.container,
    required this.messenger,
    required this.router,
    required this.productId,
    required this.onOpen,
    required this.onUnavailable,
  });

  final BuildContext context;
  final ProviderContainer container;
  final ScaffoldMessengerState messenger;
  final GoRouter router;
  final int productId;
  final VoidCallback onOpen;
  final VoidCallback? onUnavailable;

  Future<void> send(int quantity, {required bool decrease}) async {
    final screen = router.routerDelegate.currentConfiguration;
    try {
      final hasOptions = await container
          .read(quickCartControllerProvider.notifier)
          .setQuantity(productId, quantity);
      // Not if the shopper has moved on meanwhile.
      if (hasOptions && router.routerDelegate.currentConfiguration == screen) {
        onOpen();
      }
    } catch (error) {
      if (!messenger.mounted) return;
      final failure = mapToFailure(error);
      showMessageOn(
        messenger,
        failure.message,
        action: switch (failure) {
          // Less than the cart holds can still be too many; none never is.
          ValidationFailure() when decrease && quantity > 0 => SnackBarAction(
            label: 'Remove',
            onPressed: () => send(0, decrease: true),
          ),
          ValidationFailure() ||
          UnauthorizedFailure() ||
          ForbiddenFailure() ||
          NotFoundFailure() => null,
          _ => SnackBarAction(
            label: 'Retry',
            onPressed: () => send(quantity, decrease: decrease),
          ),
        },
      );
      // The card's own list; it is gone if the card is.
      if (failure is NotFoundFailure && context.mounted) onUnavailable?.call();
    }
  }
}
