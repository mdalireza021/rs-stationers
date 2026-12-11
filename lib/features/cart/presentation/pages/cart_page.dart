import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/quantity_stepper.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/summary_row.dart';
import '../../domain/entities/cart.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../providers/cart_providers.dart';
import '../widgets/coupon_section.dart';
import '../widgets/line_item_card.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  final _busy = <String>{};

  Future<void> _change(String key, Future<void> Function() action) async {
    setState(() => _busy.add(key));
    try {
      await action();
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _busy.remove(key));
    }
  }

  Future<void> _moveToWishlist(LineItem item) => _change(item.id, () async {
    await ref.read(cartControllerProvider.notifier).moveToWishlist(item.id);
    if (mounted) showMessage(context, 'Moved to your wishlist');
  });

  Future<void> _remove(LineItem item) => _change(item.id, () async {
    await ref.read(cartControllerProvider.notifier).remove(item.id);
    if (!mounted) return;
    showMessage(
      context,
      'Removed from your cart',
      action: SnackBarAction(label: 'Undo', onPressed: () => _restore(item)),
    );
  });

  Future<void> _restore(LineItem item) async {
    if (!mounted) return;
    await _change('undo', () {
      final cart = ref.read(cartControllerProvider.notifier);
      final variantId = item.variantId;
      return variantId != null
          ? cart.addVariant(variantId, item.quantity)
          : cart.add(
              item.productId,
              item.quantity,
              item.attributes ?? const [],
            );
    });
  }

  Future<void> _empty() async {
    final confirmed = await confirmAction(
      context,
      title: 'Empty the cart?',
      message: 'Every item will be removed.',
      confirmLabel: 'Empty cart',
    );
    if (confirmed) {
      await _change('all', ref.read(cartControllerProvider.notifier).clear);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(cartOnProvider)) {
      return Scaffold(
        appBar: AppBar(title: const Text('Cart')),
        body: const EmptyView(
          icon: Icons.shopping_cart_outlined,
          title: 'Ordering is not available',
          message: 'The store has switched it off for now.',
        ),
      );
    }
    final value = ref.watch(cartControllerProvider);
    final cart = value.current;
    final hasItems = cart != null && cart.items.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        actions: [
          if (hasItems)
            IconButton(
              tooltip: 'Empty cart',
              onPressed: _busy.isEmpty ? _empty : null,
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(cartControllerProvider),
        loading: const ListSkeleton(rows: 4, rowHeight: 120),
        data: (cart) => RefreshIndicator(
          onRefresh: ref.read(cartControllerProvider.notifier).reload,
          child: cart.items.isEmpty
              ? EmptyView(
                  icon: Icons.shopping_cart_outlined,
                  title: 'Your cart is empty',
                  message: 'Find something you need.',
                  action: FilledButton(
                    onPressed: () => context.go(Routes.home),
                    child: const Text('Start shopping'),
                  ),
                )
              : _contents(cart),
        ),
      ),
      bottomNavigationBar: !hasItems
          ? null
          : BottomActionBar(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cart.formattedTotalBeforeShipping == null
                              ? 'Subtotal'
                              : 'Total',
                          style: context.texts.bodySmall,
                        ),
                        Text(
                          cart.formattedTotalBeforeShipping ??
                              cart.formattedSubTotal ??
                              '',
                          style: context.texts.titleLarge,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: FilledButton(
                      onPressed: cart.isCheckoutAllowed && _busy.isEmpty
                          ? () => context.push(Routes.checkout)
                          : null,
                      child: const Text('Checkout'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _contents(Cart cart) {
    final controller = ref.read(cartControllerProvider.notifier);
    final total = cart.formattedTotalBeforeShipping;
    // A server without the new totals does not have the move route either.
    final canSave = ref.watch(wishlistOnProvider) && total != null;
    final toMinimum = (cart.amountToOrderMinimum ?? 0) > 0
        ? cart.formattedAmountToOrderMinimum
        : null;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(Space.lg),
      children: [
        ContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Space.md,
            children: [
              if (toMinimum != null)
                NoticeBanner(
                  tone: BannerTone.warning,
                  message: 'Add $toMinimum more to place an order',
                )
              else if (cart.warnings.isNotEmpty)
                NoticeBanner(
                  tone: BannerTone.warning,
                  message: cart.warnings.join('\n'),
                )
              else if (!cart.isCheckoutAllowed)
                const NoticeBanner(
                  tone: BannerTone.warning,
                  message: 'Fix the items below to continue to checkout.',
                ),
              for (final item in cart.items)
                LineItemCard(
                  key: ValueKey(item.id),
                  item: item,
                  busy: _busy.contains(item.id),
                  onOpen: switch (item.productSeName) {
                    final slug? => () => context.push(Routes.product(slug)),
                    null => null,
                  },
                  actions: SizedBox(
                    width: double.infinity,
                    // The buttons move to a second row on a narrow phone.
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        QuantityStepper(
                          value: item.quantity,
                          // Outside the limits, one tap goes to the nearest
                          // allowed one.
                          min: item.orderMinimumQuantity,
                          max: item.orderMaximumQuantity,
                          enabled: !_busy.contains(item.id),
                          onChanged: (quantity) => _change(
                            item.id,
                            () => controller.setQuantity(item.id, quantity),
                          ),
                        ),
                        if (canSave)
                          TextButton.icon(
                            onPressed: _busy.contains(item.id)
                                ? null
                                : () => _moveToWishlist(item),
                            icon: const Icon(Icons.favorite_border),
                            label: const Text('Move to wishlist'),
                          ),
                        TextButton.icon(
                          onPressed: _busy.contains(item.id)
                              ? null
                              : () => _remove(item),
                          icon: const Icon(Icons.delete_outline),
                          label: const Text('Remove'),
                        ),
                      ],
                    ),
                  ),
                ),
              CouponSection(coupons: cart.appliedCoupons),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Space.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SummaryRow(
                        label: 'Subtotal',
                        value: cart.formattedSubTotal ?? '',
                      ),
                      if ((cart.subTotalDiscount ?? 0) > 0)
                        SummaryRow(
                          label: 'Discount',
                          value: '-${cart.formattedSubTotalDiscount ?? ''}',
                          valueColor: context.store.success,
                        ),
                      if (total != null)
                        SummaryRow(
                          label: 'Total',
                          value: total,
                          emphasized: true,
                        ),
                      const SizedBox(height: Space.sm),
                      _DeliveryNote(cart: cart),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// How the cart stands on free delivery.
class _DeliveryNote extends StatelessWidget {
  const _DeliveryNote({required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final missing = (cart.amountToFreeShipping ?? 0) > 0
        ? cart.formattedAmountToFreeShipping
        : null;
    final threshold = cart.freeShippingOverAmount ?? 0;
    final message = cart.isFreeShipping
        ? 'You get free delivery'
        : missing != null
        ? 'Add $missing more for free delivery'
        : 'Delivery charges are shown at checkout.';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.sm,
      children: [
        Text(
          message,
          style: context.texts.bodySmall?.copyWith(
            color: cart.isFreeShipping
                ? context.store.success
                : context.colors.onSurfaceVariant,
          ),
        ),
        // Only a width, so no money is worked out here.
        if (!cart.isFreeShipping && threshold > 0)
          LinearProgressIndicator(
            value: ((cart.totalBeforeShipping ?? 0) / threshold).clamp(0, 1),
            semanticsLabel: 'Progress to free delivery',
          ),
      ],
    );
  }
}
