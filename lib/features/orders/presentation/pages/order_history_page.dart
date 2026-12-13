import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/utils/settled.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/presentation/widgets/require_sign_in.dart';
import '../../domain/entities/order_history.dart';
import '../providers/order_providers.dart';
import '../widgets/status_chip.dart';
import '../../../../core/l10n/l10n.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) => RequireSignIn(
    title: context.tr(StringKeys.accountMyOrders),
    child: _History(),
  );
}

class _History extends ConsumerWidget {
  const _History();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<void> loadMore() async {
      try {
        await ref.read(orderHistoryControllerProvider.notifier).loadMore();
      } catch (error) {
        if (context.mounted) showError(context, error);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(context.tr(StringKeys.accountMyOrders))),
      body: AsyncView(
        value: ref.watch(orderHistoryControllerProvider),
        onRetry: () => ref.invalidate(orderHistoryControllerProvider),
        loading: const ListSkeleton(rowHeight: 104),
        data: (history) => RefreshIndicator(
          onRefresh: () =>
              settled(ref.refresh(orderHistoryControllerProvider.future)),
          child: history.orders.isEmpty
              ? EmptyView(
                  icon: Icons.receipt_long_outlined,
                  title: context.tr(StringKeys.ordersNone),
                  action: FilledButton(
                    onPressed: () => context.go(Routes.home),
                    child: Text(context.tr(StringKeys.commonStartShopping)),
                  ),
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(Space.lg),
                  itemCount: history.orders.length + (history.hasMore ? 1 : 0),
                  separatorBuilder: (_, _) => const SizedBox(height: Space.md),
                  itemBuilder: (context, index) =>
                      index == history.orders.length
                      ? Center(
                          child: OutlinedButton(
                            onPressed: loadMore,
                            child: Text(context.tr(StringKeys.ordersShowOlder)),
                          ),
                        )
                      : ContentWidth(
                          child: _OrderCard(order: history.orders[index]),
                        ),
                ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final OrderEntry order;

  @override
  Widget build(BuildContext context) {
    final created = order.createdOn;
    final items = order.itemCount == 1
        ? context.tr(StringKeys.ordersOneItem)
        : context.tr(StringKeys.ordersItemsCount, {'count': order.itemCount});
    return Card(
      child: InkWell(
        onTap: () => context.push(Routes.order(order.orderId)),
        child: Padding(
          padding: const EdgeInsets.all(Space.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      order.customOrderNumber ??
                          context.tr(StringKeys.ordersOrderNumber, {
                            'number': order.orderId,
                          }),
                      style: context.texts.titleMedium,
                    ),
                  ),
                  Text(
                    order.formattedOrderTotal ?? '',
                    style: context.texts.titleMedium,
                  ),
                ],
              ),
              const SizedBox(height: Space.xs),
              Text(
                [
                  if (created != null) formatDhakaDateTime(created),
                  items,
                  ?order.paymentMethodName,
                ].join(' · '),
                style: context.texts.bodySmall,
              ),
              const SizedBox(height: Space.sm),
              Wrap(
                spacing: Space.sm,
                children: [
                  if (order.statusName != null)
                    StatusChip(status: order.statusName!)
                  else ...[
                    if (order.orderStatus != null)
                      StatusChip(status: order.orderStatus!),
                    if (order.shippingStatus != null)
                      StatusChip(status: order.shippingStatus!),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
