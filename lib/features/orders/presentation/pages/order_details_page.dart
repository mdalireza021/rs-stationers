import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/settled.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../addresses/domain/entities/address.dart';
import '../../../auth/presentation/widgets/require_sign_in.dart';
import '../../../cart/presentation/providers/cart_providers.dart';
import '../../domain/entities/order.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../orders_injection.dart';
import '../providers/invoice_providers.dart';
import '../providers/order_providers.dart';
import '../widgets/order_breakdown.dart';
import '../widgets/status_chip.dart';
import '../widgets/status_timeline.dart';
import '../../../../core/l10n/l10n.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key, required this.orderId});

  final int? orderId;

  @override
  Widget build(BuildContext context) {
    final id = orderId;
    if (id == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyView(title: context.tr(StringKeys.ordersNotFound)),
      );
    }
    return RequireSignIn(
      title: context.tr(StringKeys.ordersOrder),
      child: _Details(orderId: id),
    );
  }
}

enum _Action { cancel, reorder, invoice }

class _Details extends ConsumerStatefulWidget {
  const _Details({required this.orderId});

  final int orderId;

  @override
  ConsumerState<_Details> createState() => _DetailsState();
}

class _DetailsState extends ConsumerState<_Details> {
  /// The action under way, so only its own button shows progress.
  _Action? _running;

  Future<void> _run(_Action name, Future<void> Function() action) async {
    setState(() => _running = name);
    try {
      await action();
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _running = null);
    }
  }

  Future<void> _cancel() async {
    final confirmed = await confirmAction(
      context,
      title: context.tr(StringKeys.ordersCancelTitle),
      message: context.tr(StringKeys.ordersCancelMessage),
      confirmLabel: context.tr(StringKeys.ordersCancelOrder),
    );
    if (!confirmed || !mounted) return;
    await _run(_Action.cancel, () async {
      await ref.read(orderDetailsProvider(widget.orderId).notifier).cancel();
      if (mounted) {
        showMessage(context, context.tr(StringKeys.ordersCancelledDone));
      }
    });
  }

  Future<void> _downloadInvoice(Order order) => _run(_Action.invoice, () async {
    final invoices = ref.read(invoicesProvider);
    try {
      final name = await invoices.download(
        widget.orderId,
        order.customOrderNumber,
      );
      if (name == null || !mounted) return;
      showMessage(
        context,
        context.tr(StringKeys.ordersInvoiceDownloaded),
        action: SnackBarAction(
          label: context.tr(StringKeys.commonOpen),
          onPressed: () => invoices.open(name),
        ),
      );
    } on ValidationFailure {
      // For example it was cancelled meanwhile: show where it stands.
      if (mounted) ref.invalidate(orderDetailsProvider(widget.orderId));
      rethrow;
    }
  });

  Future<void> _reorder() => _run(_Action.reorder, () async {
    final result = await ref
        .read(orderRepositoryProvider)
        .reorder(widget.orderId);
    if (!mounted) return;
    ref.read(cartControllerProvider.notifier).reload();
    if (result.warnings.isNotEmpty) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.tr(StringKeys.ordersReorderPartial)),
          content: Text(result.warnings.join('\n')),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.tr(StringKeys.commonOk)),
            ),
          ],
        ),
      );
    }
    if (!mounted) return;
    if (result.addedProducts > 0) {
      context.go(Routes.cart);
    } else if (result.warnings.isEmpty) {
      showMessage(context, context.tr(StringKeys.ordersReorderNone));
    }
  });

  @override
  Widget build(BuildContext context) {
    final provider = orderDetailsProvider(widget.orderId);
    final value = ref.watch(provider);
    final order = value.value;
    final cartOn = ref.watch(cartOnProvider);
    return Scaffold(
      appBar: AppBar(title: Text(order?.customOrderNumber ?? 'Order')),
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(provider),
        data: (order) => RefreshIndicator(
          onRefresh: () => settled(ref.refresh(provider.future)),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(Space.lg),
            children: [ContentWidth(child: _content(order))],
          ),
        ),
      ),
      bottomNavigationBar: order == null || !(cartOn || order.isCancellable)
          ? null
          : BottomActionBar(
              child: Row(
                spacing: Space.md,
                children: [
                  if (order.isCancellable)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _running == null ? _cancel : null,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.colors.error,
                        ),
                        child: _running == _Action.cancel
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(context.tr(StringKeys.ordersCancelOrder)),
                      ),
                    ),
                  if (cartOn)
                    Expanded(
                      child: SubmitButton(
                        label: context.tr(StringKeys.ordersOrderAgain),
                        busy: _running == _Action.reorder,
                        onPressed: _running == null ? _reorder : null,
                      ),
                    ),
                ],
              ),
            ),
    );
  }

  Widget _content(Order order) {
    final created = order.createdOn;
    Widget card(String title, List<Widget> children) => Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: context.texts.titleMedium),
            const SizedBox(height: Space.sm),
            ...children,
          ],
        ),
      ),
    );
    List<Widget> address(Address address) => [
      Text(address.fullName ?? ''),
      Text(address.phone ?? ''),
      Text(address.lines),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.md,
      children: [
        card('Status', [
          if (created != null)
            Text(
              context.tr(StringKeys.ordersPlaced, {
                'date': formatDhakaDateTime(created),
              }),
            ),
          const SizedBox(height: Space.sm),
          for (final (label, status) in [
            if (order.statusName != null)
              ('Order', order.statusName)
            else ...[
              ('Order', order.orderStatus),
              (context.tr(StringKeys.commonDelivery), order.shippingStatus),
            ],
            (context.tr(StringKeys.commonPayment), order.paymentStatus),
          ])
            if (status != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Space.xs),
                child: Row(
                  children: [
                    Expanded(child: Text(label)),
                    StatusChip(status: status),
                  ],
                ),
              ),
          if (order.statusHistory.isNotEmpty) ...[
            const Divider(height: Space.xl),
            StatusTimeline(steps: order.statusHistory),
          ],
        ]),
        if (order.notes.isNotEmpty)
          card(context.tr(StringKeys.ordersUpdates), [
            for (final note in order.notes)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(note.note),
                subtitle: note.createdOn == null
                    ? null
                    : Text(formatDhakaDateTime(note.createdOn!)),
              ),
          ]),
        OrderBreakdown(
          order: order,
          onOpenItem: (item) {
            final slug = item.productSeName;
            if (slug != null) context.push(Routes.product(slug));
          },
        ),
        if (order.shippingAddress != null)
          card(context.tr(StringKeys.checkoutDeliveryAddress), [
            ...address(order.shippingAddress!),
            if (order.shippingMethodName != null) ...[
              const SizedBox(height: Space.sm),
              Text(order.shippingMethodName!),
            ],
          ]),
        if (order.billingAddress != null &&
            order.billingAddress != order.shippingAddress)
          card(
            context.tr(StringKeys.checkoutBillingAddress),
            address(order.billingAddress!),
          ),
        card(context.tr(StringKeys.commonPayment), [
          Text(
            order.paymentMethodName ??
                context.tr(StringKeys.commonCashOnDelivery),
          ),
        ]),
        if (order.isInvoiceAvailable)
          OutlinedButton.icon(
            onPressed: _running == null ? () => _downloadInvoice(order) : null,
            icon: _running == _Action.invoice
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.download_outlined),
            label: Text(context.tr(StringKeys.ordersDownloadInvoice)),
          ),
        if ((order.customerNote ?? '').isNotEmpty)
          card(context.tr(StringKeys.ordersYourNote), [
            Text(order.customerNote!),
          ]),
      ],
    );
  }
}
