import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/session/session.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/layout.dart';
import '../../../addresses/domain/entities/address.dart';
import '../../../addresses/presentation/providers/address_providers.dart';
import '../../../cart/presentation/providers/cart_providers.dart';
import '../../../coupons/presentation/coupon_messages.dart';
import '../../../coupons/presentation/providers/coupon_providers.dart';
import '../../../coupons/presentation/widgets/coupon_section.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/presentation/widgets/order_breakdown.dart';
import '../../checkout_injection.dart';
import '../../domain/entities/checkout_form.dart';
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
  var _placing = false;
  String? _error;

  late final AppLifecycleListener _lifecycle;

  /// The form on screen, once it is complete.
  CheckoutForm? _form;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refreshExpiredQuote);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _note.dispose();
    super.dispose();
  }

  /// A quote lasts a short while; a customer coming back gets a new one.
  void _refreshExpiredQuote() {
    final form = _form;
    // A retry must stay possible: the cart is empty if the order went through.
    if (form == null ||
        _placing ||
        ref.read(placeOrderProvider).isRetryPending) {
      return;
    }
    final expiresAt = ref
        .read(checkoutSummaryProvider(form))
        .value
        ?.shippingQuoteExpiresAt;
    if (expiresAt != null && !DateTime.now().isBefore(expiresAt)) {
      ref.invalidate(checkoutSummaryProvider(form));
    }
  }

  /// Orders what [summary] shows.
  Future<void> _place(CheckoutForm form, Order summary) async {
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
            .toBody(
              shippingQuote: summary.shippingQuote,
              expectedTotal: summary.orderTotal,
            ),
      );
      cart.reload();
      if (mounted) context.pushReplacement(Routes.orderPlaced, extra: order);
      return;
    } catch (error) {
      if (!mounted) return;
      final failure = mapToFailure(error);
      if (failure is ConflictFailure || failure.data != null) {
        setState(() => _placing = false);
        await _handleRefusal(form, failure);
        return;
      }
      final coupon = isCouponCode(failure.code);
      setState(
        () => _error = PlaceOrder.isOutcomeUnknown(failure)
            ? '${failure.message}\nWe could not confirm your order. Tap '
                  '"Place order" again: it will not be ordered twice.'
            : coupon
            ? couponCodeMessage(failure.code!, failure.message)
            : failure.message,
      );
      // The coupon was refused: show it as the server sees it now.
      if (coupon) ref.invalidate(appliedCouponProvider);
      // A refusal means something needs another look; an unknown outcome must
      // leave the screen as it is so the same order can be retried.
      if (!PlaceOrder.isOutcomeUnknown(failure)) {
        ref.invalidate(checkoutSummaryProvider);
        cart.reload();
      }
    }
    if (mounted) setState(() => _placing = false);
  }

  /// The total or the delivery changed, or stock ran out. Nothing was ordered.
  Future<void> _handleRefusal(CheckoutForm form, Failure failure) async {
    ref.invalidate(checkoutSummaryProvider);
    final data = failure.data;
    if (data is! Map<String, dynamic> || data['OrderTotal'] == null) {
      ref.read(cartControllerProvider.notifier).reload();
      if (isCouponCode(failure.code)) ref.invalidate(appliedCouponProvider);
      setState(
        () => _error = isCouponCode(failure.code)
            ? couponCodeMessage(failure.code!, failure.message)
            : failure.message,
      );
      return;
    }
    final updated = Order.fromJson(data);
    final (title, reason) = switch (failure.code) {
      'SHIPPING_PRICE_CHANGED' => (
        'The delivery charge has changed',
        'The delivery charge changed.',
      ),
      'SHIPPING_METHOD_CHANGED' => (
        'Delivery has changed',
        'The delivery for this address changed.',
      ),
      'SHIPPING_QUOTE_EXPIRED' ||
      'SHIPPING_QUOTE_REQUIRED' ||
      'SHIPPING_QUOTE_INVALID' => (
        'Please confirm again',
        'The delivery charge was checked again.',
      ),
      _ => ('The total has changed', 'Prices or delivery changed.'),
    };
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(
          '$reason Delivery is '
          '${updated.isFreeShipping ? 'free' : updated.formattedShipping} and '
          'the total is ${updated.formattedOrderTotal}. Nothing has been '
          'ordered yet.',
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
      await _place(form, updated);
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

    final form = _shipping == null || (!_billToDelivery && _billing == null)
        ? null
        : CheckoutForm(
            shipping: _shipping!.$1,
            billing: _billToDelivery ? null : _billing!.$1,
          );
    _form = form;
    final summary = form == null
        ? null
        : ref.watch(checkoutSummaryProvider(form));
    if (form != null) {
      // The saved address was deleted elsewhere: read the address book again.
      ref.listen(checkoutSummaryProvider(form), (_, next) {
        final error = next.error;
        final code = error == null ? null : mapToFailure(error).code;
        if (code == 'ADDRESS_NOT_FOUND') {
          ref.invalidate(addressBookControllerProvider);
        }
        // The server checks the coupon with every total: show what it found.
        if (isCouponCode(code)) ref.invalidate(appliedCouponProvider);
      });
    }
    final order = summary?.value;
    // The saved address, when there is one: where delivery is priced for.
    final shippingAddressId = switch (_shipping?.$1) {
      SavedAddress(:final id) => id,
      _ => null,
    };
    // The coupon stopped working: the server will not total the order until
    // it is removed, so say so instead of showing a load error.
    final couponRefused = summary != null && summary.hasError
        ? mapToFailure(summary.error!).code
        : null;
    // The store may not take orders from guests.
    final mustSignIn =
        !ref.watch(isSignedInProvider) &&
        summary != null &&
        summary.hasError &&
        mapToFailure(summary.error!) is UnauthorizedFailure;
    // An earlier answer is kept through a failed reload; do not order from it.
    final ready =
        form != null &&
        order != null &&
        !summary!.isLoading &&
        !summary.hasError;

    return PopScope(
      canPop: !_placing,
      child: Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: ListView(
          scrollCacheExtent: ScrollCacheExtent.pixels(4000),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(Space.lg),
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
                    title: 'Coupon',
                    child: CouponSection(shippingAddressId: shippingAddressId),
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
                  else if (isCouponCode(couponRefused))
                    NoticeBanner(
                      message:
                          '${couponCodeMessage(couponRefused!, 'This coupon no longer applies.')} '
                          'Remove the coupon to see your total.',
                      tone: BannerTone.warning,
                    )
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
            onPressed: ready ? () => _place(form, order) : null,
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
