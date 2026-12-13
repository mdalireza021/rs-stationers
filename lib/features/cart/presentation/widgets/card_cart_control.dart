import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../catalog/domain/entities/product_summary.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../providers/cart_providers.dart';
import '../providers/quick_cart_providers.dart';
import '../../../../core/l10n/l10n.dart';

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
    final hasOptions = product.hasOptions;
    final variantId = product.defaultVariantId;
    final target = ref.watch(
      quickCartControllerProvider.select((targets) => targets[variantId]),
    );
    final line = ref.watch(
      cartControllerProvider.select((value) {
        final cart = value.current;
        if (cart == null) return null;
        final item = variantId == null ? null : cart.variantLine(variantId);
        return (
          quantity: hasOptions
              ? cart.productQuantity(product.productId)
              : item?.quantity ?? 0,
          minimum: item?.orderMinimumQuantity ?? 1,
          maximum: item?.orderMaximumQuantity,
        );
      }),
    );
    // Nothing until the cart is known, or without a variant to add.
    if (line == null || (!hasOptions && variantId == null)) {
      return const SizedBox.shrink();
    }

    final quantity = hasOptions ? line.quantity : target ?? line.quantity;
    final minimum = line.minimum;
    final maximum = line.maximum;
    final canBuy = product.inStock;
    final name = product.name;

    /// One step down; below the minimum there is only "none".
    int below() {
      if (quantity <= minimum) return 0;
      return maximum != null && quantity > maximum ? maximum : quantity - 1;
    }

    final Widget control;
    if (quantity == 0) {
      control = !canBuy
          ? const SizedBox.shrink()
          : IconButton.filled(
              key: const ValueKey('add'),
              tooltip: hasOptions
                  ? context.tr(StringKeys.cartChooseOptionsFor, {'name': name})
                  : context.tr(StringKeys.cartAddNamed, {'name': name}),
              onPressed: hasOptions
                  ? onOpen
                  : () => _set(context, from: 0, to: minimum),
              icon: const Icon(Icons.add),
            );
    } else if (hasOptions) {
      control = Tooltip(
        key: const ValueKey('count'),
        message: context.tr(StringKeys.cartChooseOptionsFor, {'name': name}),
        child: FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 40),
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            shape: const StadiumBorder(),
          ),
          onPressed: canBuy ? onOpen : null,
          icon: const Icon(Icons.shopping_cart, size: 18),
          label: Text(
            '$quantity',
            semanticsLabel: context.tr(StringKeys.cartInCartCount, {
              'count': quantity,
            }),
          ),
        ),
      );
    } else {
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
              tooltip: quantity <= minimum
                  ? context.tr(StringKeys.cartRemoveNamed, {'name': name})
                  : context.tr(StringKeys.cartDecreaseNamed, {'name': name}),
              onPressed: () => _set(context, from: quantity, to: below()),
              icon: const Icon(Icons.remove),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 24),
              child: Text(
                '$quantity',
                semanticsLabel: context.tr(StringKeys.cartInCartCount, {
                  'count': quantity,
                }),
                textAlign: TextAlign.center,
                style: context.texts.titleSmall?.copyWith(color: color),
              ),
            ),
            IconButton(
              style: style,
              tooltip: context.tr(StringKeys.cartIncreaseNamed, {'name': name}),
              onPressed: canBuy && (maximum == null || quantity < maximum)
                  ? () => _set(context, from: quantity, to: quantity + 1)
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

  void _set(BuildContext context, {required int from, required int to}) {
    HapticFeedback.selectionClick();
    _Change(
      context: context,
      container: ProviderScope.containerOf(context, listen: false),
      messenger: ScaffoldMessenger.of(context),
      variantId: product.defaultVariantId!,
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
    required this.variantId,
    required this.onUnavailable,
  });

  final BuildContext context;
  final ProviderContainer container;
  final ScaffoldMessengerState messenger;
  final int variantId;
  final VoidCallback? onUnavailable;

  Future<void> send(int quantity, {required bool decrease}) async {
    try {
      await container
          .read(quickCartControllerProvider.notifier)
          .setQuantity(variantId, quantity);
    } catch (error) {
      if (!messenger.mounted) return;
      final failure = mapToFailure(error);
      showMessageOn(
        messenger,
        failure.message,
        action: switch (failure) {
          // Less than the cart holds can still be too many; none never is.
          ValidationFailure() when decrease && quantity > 0 => SnackBarAction(
            label: tr(StringKeys.commonRemove),
            onPressed: () => send(0, decrease: true),
          ),
          ValidationFailure() ||
          UnauthorizedFailure() ||
          ForbiddenFailure() ||
          NotFoundFailure() => null,
          _ => SnackBarAction(
            label: tr(StringKeys.commonRetry),
            onPressed: () => send(quantity, decrease: decrease),
          ),
        },
      );
      // The card's own list; it is gone if the card is.
      if (failure is NotFoundFailure && context.mounted) onUnavailable?.call();
    }
  }
}
