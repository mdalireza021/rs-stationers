import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/quantity_stepper.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/summary_row.dart';
import '../../../orders/presentation/widgets/totals_summary.dart';
import '../../domain/entities/cart.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../providers/cart_providers.dart';
import '../widgets/line_item_card.dart';
import '../../../../core/l10n/l10n.dart';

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
    if (mounted) {
      showMessage(context, context.tr(StringKeys.cartMovedToWishlist));
    }
  });

  Future<void> _remove(LineItem item) => _change(item.id, () async {
    await ref.read(cartControllerProvider.notifier).remove(item.id);
    if (!mounted) return;
    showMessage(
      context,
      context.tr(StringKeys.cartRemoved),
      action: SnackBarAction(
        label: context.tr(StringKeys.commonUndo),
        onPressed: () => _restore(item),
      ),
    );
  });

  Future<void> _restore(LineItem item) async {
    if (!mounted) return;
    await _change('undo', () {
      final cart = ref.read(cartControllerProvider.notifier);
      return cart.addVariant(item.variantId, item.quantity);
    });
  }

  Future<void> _empty() async {
    final confirmed = await confirmAction(
      context,
      title: context.tr(StringKeys.cartEmptyTitle),
      message: context.tr(StringKeys.cartEmptyMessage),
      confirmLabel: context.tr(StringKeys.cartEmptyAction),
    );
    if (confirmed) {
      await _change('all', ref.read(cartControllerProvider.notifier).clear);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(cartOnProvider)) {
      return Scaffold(
        appBar: AppBar(title: Text(context.tr(StringKeys.navCart))),
        body: EmptyView(
          icon: Icons.shopping_cart_outlined,
          title: context.tr(StringKeys.cartOrderingOff),
          message: context.tr(StringKeys.commonStoreSwitchedOff),
        ),
      );
    }
    final value = ref.watch(cartControllerProvider);
    final cart = value.current;
    final hasItems = cart != null && cart.items.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr(StringKeys.navCart)),
        actions: [
          if (hasItems)
            IconButton(
              tooltip: context.tr(StringKeys.cartEmptyAction),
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
                  title: context.tr(StringKeys.cartIsEmpty),
                  message: context.tr(StringKeys.cartIsEmptyHint),
                  action: FilledButton(
                    onPressed: () => context.go(Routes.home),
                    child: Text(context.tr(StringKeys.commonStartShopping)),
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
                        // Not final (no address yet): a subtotal, not a total.
                        Text(
                          _barTotal(cart).$1,
                          style: context.texts.bodySmall,
                        ),
                        Text(
                          _barTotal(cart).$2,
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
                      child: Text(context.tr(StringKeys.cartCheckout)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  /// The label and amount of the bottom bar, from the server's `Totals`.
  (String, String) _barTotal(Cart cart) {
    final t = cart.totals;
    if (t == null) {
      return (
        cart.formattedTotalBeforeShipping == null
            ? context.tr(StringKeys.commonSubtotal)
            : context.tr(StringKeys.commonTotal),
        cart.formattedTotalBeforeShipping ?? cart.formattedSubTotal ?? '',
      );
    }
    final grand = t.isFinal ? t.grandTotal : null;
    return grand == null
        ? (
            context.tr(StringKeys.commonSubtotal),
            formatAmount(t.currency, t.itemsTotal),
          )
        : (context.tr(StringKeys.commonTotal), formatAmount(t.currency, grand));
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
                  message: context.tr(StringKeys.cartAddToMinimum, {
                    'amount': toMinimum,
                  }),
                )
              else if (cart.warnings.isNotEmpty)
                NoticeBanner(
                  tone: BannerTone.warning,
                  message: cart.warnings.join('\n'),
                )
              else if (!cart.isCheckoutAllowed)
                NoticeBanner(
                  tone: BannerTone.warning,
                  message: context.tr(StringKeys.cartFixItems),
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
                            label: Text(
                              context.tr(StringKeys.cartMoveToWishlist),
                            ),
                          ),
                        TextButton.icon(
                          onPressed: _busy.contains(item.id)
                              ? null
                              : () => _remove(item),
                          icon: const Icon(Icons.delete_outline),
                          label: Text(context.tr(StringKeys.commonRemove)),
                        ),
                      ],
                    ),
                  ),
                ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Space.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (cart.totals case final totals?)
                        TotalsSummary(totals: totals)
                      else ...[
                        SummaryRow(
                          label: context.tr(StringKeys.commonSubtotal),
                          value: cart.formattedSubTotal ?? '',
                        ),
                        if (total != null)
                          SummaryRow(
                            label: context.tr(StringKeys.commonTotal),
                            value: total,
                            emphasized: true,
                          ),
                      ],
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
        ? context.tr(StringKeys.cartFreeDeliveryEarned)
        : missing != null
        ? context.tr(StringKeys.cartAddForFreeDelivery, {'amount': missing})
        : context.tr(StringKeys.cartDeliveryAtCheckout);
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
            semanticsLabel: context.tr(StringKeys.cartFreeDeliveryProgress),
          ),
      ],
    );
  }
}
