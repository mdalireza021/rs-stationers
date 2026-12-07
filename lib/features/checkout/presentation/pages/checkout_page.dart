import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/session/session.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/layout.dart';
import '../../../addresses/domain/entities/address.dart';
import '../../../cart/presentation/providers/cart_providers.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/presentation/widgets/order_breakdown.dart';
import '../../checkout_injection.dart';
import '../../domain/entities/checkout_form.dart';
import '../../domain/entities/shipping_estimate.dart';
import '../../domain/usecases/place_order.dart';
import '../providers/checkout_providers.dart';
import '../widgets/address_section.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key});

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  final _note = TextEditingController();
  (CheckoutAddress, Address)? _shipping;
  (CheckoutAddress, Address)? _billing;
  var _billToDelivery = true;
  int? _methodId;
  var _placing = false;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  /// The delivery method in effect: the chosen one, else the first offered.
  int? _method(ShippingEstimate? estimate) {
    final options = estimate?.shippingOptions ?? const <ShippingOption>[];
    return options.any((o) => o.shippingMethodId == _methodId)
        ? _methodId
        : options.firstOrNull?.shippingMethodId;
  }

  Future<void> _place(CheckoutForm form, num expectedTotal) async {
    if (_placing) return;
    final placeOrder = ref.read(placeOrderProvider);
    final cart = ref.read(cartControllerProvider.notifier);
    setState(() {
      _placing = true;
      _error = null;
    });
    try {
      final order = await placeOrder(
        form
            .copyWith(customerNote: _note.text)
            .toBody(expectedTotal: expectedTotal),
      );
      cart.reload();
      if (mounted) context.pushReplacement(Routes.orderPlaced, extra: order);
      return;
    } on ConflictFailure catch (failure) {
      if (!mounted) return;
      setState(() => _placing = false);
      await _handleConflict(form, failure);
      return;
    } catch (error) {
      if (!mounted) return;
      final failure = mapToFailure(error);
      setState(
        () => _error = PlaceOrder.isOutcomeUnknown(failure)
            ? '${failure.message}\nWe could not confirm your order. Tap '
                  '"Place order" again: it will not be ordered twice.'
            : failure.message,
      );
      // A refusal means something needs another look; an unknown outcome must
      // leave the screen as it is so the same order can be retried.
      if (!PlaceOrder.isOutcomeUnknown(failure)) {
        ref.invalidate(checkoutSummaryProvider);
        cart.reload();
      }
    }
    if (mounted) setState(() => _placing = false);
  }

  /// The total changed, or stock ran out. Nothing was ordered.
  Future<void> _handleConflict(
    CheckoutForm form,
    ConflictFailure failure,
  ) async {
    ref.invalidate(checkoutSummaryProvider);
    ref.invalidate(shippingEstimateProvider);
    final data = failure.data;
    if (data is! Map<String, dynamic> || data['OrderTotal'] == null) {
      ref.read(cartControllerProvider.notifier).reload();
      setState(() => _error = failure.message);
      return;
    }
    final updated = Order.fromJson(data);
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('The total has changed'),
        content: Text(
          'Prices or delivery changed. The new total is '
          '${updated.formattedOrderTotal}. Nothing has been ordered yet.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Review'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Place order'),
          ),
        ],
      ),
    );
    if ((accepted ?? false) && mounted) {
      await _place(form, updated.orderTotal);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Signing in or out changes whose addresses these are.
    ref.listen(sessionProvider, (_, _) {
      setState(() {
        _shipping = null;
        _billing = null;
        _billToDelivery = true;
        _error = null;
      });
    });

    final address = _shipping?.$2;
    final district = address?.districtId;
    final estimate = district == null
        ? null
        : ref.watch(shippingEstimateProvider(district, address!.cityId));
    final methodId = _method(estimate?.value);

    final form =
        _shipping == null ||
            methodId == null ||
            (!_billToDelivery && _billing == null)
        ? null
        : CheckoutForm(
            shipping: _shipping!.$1,
            billing: _billToDelivery ? null : _billing!.$1,
            shippingMethodId: methodId,
          );
    final summary = form == null
        ? null
        : ref.watch(checkoutSummaryProvider(form));
    final order = summary?.value;
    // The store may not take orders from guests.
    final mustSignIn =
        !ref.watch(isSignedInProvider) &&
        summary != null &&
        summary.hasError &&
        mapToFailure(summary.error!) is UnauthorizedFailure;
    final ready = form != null && order != null && !summary!.isLoading;

    return PopScope(
      canPop: !_placing,
      child: Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(Space.lg),
          // Keeps typed addresses when scrolled out of view.
          cacheExtent: 4000,
          children: [
            ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Space.md,
                children: [
                  if (!ref.watch(isSignedInProvider))
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.person_outline),
                        title: const Text('Have an account?'),
                        subtitle: const Text('Sign in to use saved addresses.'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.push(Routes.login),
                      ),
                    ),
                  CheckoutSection(
                    title: 'Delivery address',
                    child: AddressSection(
                      value: _shipping,
                      onChanged: (value) => setState(() {
                        _shipping = value;
                        _error = null;
                      }),
                    ),
                  ),
                  Card(
                    child: SwitchListTile(
                      title: const Text('Bill to the delivery address'),
                      value: _billToDelivery,
                      onChanged: (value) => setState(() {
                        _billToDelivery = value;
                        _billing = null;
                      }),
                    ),
                  ),
                  if (!_billToDelivery)
                    CheckoutSection(
                      title: 'Billing address',
                      child: AddressSection(
                        value: _billing,
                        onChanged: (value) => setState(() => _billing = value),
                      ),
                    ),
                  CheckoutSection(
                    title: 'Delivery method',
                    child: estimate == null
                        ? const Text('Choose a delivery address first.')
                        : AsyncView(
                            value: estimate,
                            onRetry: () =>
                                ref.invalidate(shippingEstimateProvider),
                            data: (data) => _DeliveryOptions(
                              estimate: data,
                              selected: methodId,
                              onChanged: (id) => setState(() => _methodId = id),
                            ),
                          ),
                  ),
                  const CheckoutSection(
                    title: 'Payment',
                    child: Row(
                      children: [
                        Icon(Icons.payments_outlined),
                        SizedBox(width: Space.md),
                        Expanded(child: Text('Cash on delivery')),
                        Icon(Icons.check_circle),
                      ],
                    ),
                  ),
                  CheckoutSection(
                    title: 'Note for the store',
                    child: TextField(
                      controller: _note,
                      maxLength: 1000,
                      minLines: 2,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: 'For example: please call before delivery',
                      ),
                    ),
                  ),
                  if (mustSignIn)
                    const _SignInToOrder()
                  else if (summary != null)
                    AsyncView(
                      value: summary,
                      onRetry: () =>
                          ref.invalidate(checkoutSummaryProvider(form!)),
                      data: (data) => OrderBreakdown(order: data),
                    ),
                  if (_error != null) NoticeBanner(message: _error!),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomActionBar(
          child: SubmitButton(
            label: ready
                ? 'Place order · ${order.formattedOrderTotal ?? ''}'
                : 'Place order',
            busy: _placing,
            onPressed: ready ? () => _place(form, order.orderTotal) : null,
          ),
        ),
      ),
    );
  }
}

class _SignInToOrder extends StatelessWidget {
  const _SignInToOrder();

  @override
  Widget build(BuildContext context) => CheckoutSection(
    title: 'Sign in to place your order',
    child: FilledButton(
      onPressed: () => context.push(Routes.login),
      child: const Text('Sign in'),
    ),
  );
}

class _DeliveryOptions extends StatelessWidget {
  const _DeliveryOptions({
    required this.estimate,
    required this.selected,
    required this.onChanged,
  });

  final ShippingEstimate estimate;
  final int? selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final missing = estimate.amountToFreeShipping ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.sm,
      children: [
        if (estimate.isFreeShipping)
          const NoticeBanner(
            tone: BannerTone.success,
            message: 'You get free delivery.',
          )
        else if (missing > 0)
          NoticeBanner(
            tone: BannerTone.info,
            message:
                'Add ${estimate.formattedAmountToFreeShipping} more for free '
                'delivery.',
          ),
        if (estimate.warnings.isNotEmpty)
          NoticeBanner(
            tone: BannerTone.warning,
            message: estimate.warnings.join('\n'),
          ),
        RadioGroup<int>(
          groupValue: selected,
          onChanged: (id) {
            if (id != null) onChanged(id);
          },
          child: Column(
            children: [
              for (final option in estimate.shippingOptions)
                RadioListTile<int>(
                  contentPadding: EdgeInsets.zero,
                  value: option.shippingMethodId,
                  title: Text(option.name),
                  subtitle: option.description == null
                      ? null
                      : Text(option.description!),
                  secondary: Text(
                    option.formattedRate ?? '',
                    style: context.texts.titleSmall,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
