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
import '../../../../core/utils/money.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_totals.dart';
import '../../../orders/presentation/widgets/order_breakdown.dart';
import '../../checkout_injection.dart';
import '../../domain/entities/checkout_form.dart';
import '../../domain/usecases/place_order.dart';
import '../providers/checkout_providers.dart';
import '../widgets/address_section.dart';
import '../../../../core/l10n/l10n.dart';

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
              expectedTotal: _expectedTotal(summary),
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
            ? tr(StringKeys.checkoutUnconfirmed, {'message': failure.message})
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

  /// The `ExpectedTotal` to send: the grand total of the summary the customer
  /// saw, as a number. Read for sending only; no arithmetic.
  num _expectedTotal(Order summary) {
    final grand = summary.totals?.grandTotal;
    return (grand == null ? null : num.tryParse(grand)) ?? summary.orderTotal;
  }

  /// The grand total as the server wrote it.
  String _totalLabel(Order order) {
    final t = order.totals;
    final grand = t?.grandTotal;
    return t != null && grand != null
        ? formatAmount(t.currency, grand)
        : order.formattedOrderTotal ?? '';
  }

  String _refusalSummary(Order updated) {
    final t = updated.totals;
    if (t == null) {
      return tr(StringKeys.checkoutDeliveryAndTotal, {
        'delivery': updated.isFreeShipping
            ? tr(StringKeys.checkoutDeliveryFree)
            : updated.formattedShipping,
        'total': updated.formattedOrderTotal,
      });
    }
    final delivery = t.shippingTotal == null
        ? tr(StringKeys.checkoutDeliveryUnknown)
        : t.isShippingFree
        ? tr(StringKeys.checkoutDeliveryFree)
        : formatAmount(t.currency, t.shippingTotal!);
    return t.grandTotal == null
        ? tr(StringKeys.checkoutDeliveryOnly, {'delivery': delivery})
        : tr(StringKeys.checkoutDeliveryAndTotal, {
            'delivery': delivery,
            'total': formatAmount(t.currency, t.grandTotal!),
          });
  }

  /// The total or the delivery changed, or stock ran out. Nothing was ordered.
  Future<void> _handleRefusal(CheckoutForm form, Failure failure) async {
    ref.invalidate(checkoutSummaryProvider);
    final data = failure.data;
    if (data is! Map<String, dynamic> ||
        data['Totals'] == null && data['OrderTotal'] == null) {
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
        context.tr(StringKeys.checkoutRefusedPriceTitle),
        context.tr(StringKeys.checkoutRefusedPriceMessage),
      ),
      'SHIPPING_METHOD_CHANGED' => (
        context.tr(StringKeys.checkoutRefusedMethodTitle),
        context.tr(StringKeys.checkoutRefusedMethodMessage),
      ),
      'SHIPPING_QUOTE_EXPIRED' ||
      'SHIPPING_QUOTE_REQUIRED' ||
      'SHIPPING_QUOTE_INVALID' => (
        context.tr(StringKeys.checkoutRefusedQuoteTitle),
        context.tr(StringKeys.checkoutRefusedQuoteMessage),
      ),
      _ => (
        context.tr(StringKeys.checkoutRefusedTotalTitle),
        context.tr(StringKeys.checkoutRefusedTotalMessage),
      ),
    };
    final accepted = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(
          tr(StringKeys.checkoutRefusedDialog, {
            'reason': reason,
            'summary': _refusalSummary(updated),
          }),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.tr(StringKeys.checkoutReview)),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.tr(StringKeys.checkoutPlaceOrder)),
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
        appBar: AppBar(title: Text(context.tr(StringKeys.cartCheckout))),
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
                        title: Text(context.tr(StringKeys.checkoutHaveAccount)),
                        subtitle: Text(
                          context.tr(StringKeys.checkoutSignInAddresses),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => context.push(Routes.login),
                      ),
                    ),
                  CheckoutSection(
                    title: context.tr(StringKeys.checkoutDeliveryAddress),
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
                      title: Text(
                        context.tr(StringKeys.checkoutBillToDelivery),
                      ),
                      value: _billToDelivery,
                      onChanged: (value) => setState(() {
                        _billToDelivery = value;
                        _billing = null;
                      }),
                    ),
                  ),
                  if (!_billToDelivery)
                    CheckoutSection(
                      title: context.tr(StringKeys.checkoutBillingAddress),
                      child: AddressSection(
                        value: _billing,
                        onChanged: (value) => setState(() => _billing = value),
                      ),
                    ),
                  CheckoutSection(
                    title: context.tr(StringKeys.commonPayment),
                    child: Row(
                      children: [
                        Icon(Icons.payments_outlined),
                        SizedBox(width: Space.md),
                        Expanded(
                          child: Text(
                            context.tr(StringKeys.commonCashOnDelivery),
                          ),
                        ),
                        Icon(Icons.check_circle),
                      ],
                    ),
                  ),
                  CheckoutSection(
                    title: context.tr(StringKeys.checkoutCoupon),
                    child: CouponSection(shippingAddressId: shippingAddressId),
                  ),
                  CheckoutSection(
                    title: context.tr(StringKeys.checkoutNote),
                    child: TextField(
                      controller: _note,
                      maxLength: 1000,
                      minLines: 2,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: context.tr(StringKeys.checkoutNoteHint),
                      ),
                    ),
                  ),
                  if (mustSignIn)
                    const _SignInToOrder()
                  else if (isCouponCode(couponRefused))
                    NoticeBanner(
                      message:
                          '${couponCodeMessage(couponRefused!, context.tr(StringKeys.couponsNoLongerApplies))} '
                          '${context.tr(StringKeys.checkoutRemoveCouponHint)}',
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
                ? context.tr(StringKeys.checkoutPlaceOrderTotal, {
                    'total': _totalLabel(order),
                  })
                : context.tr(StringKeys.checkoutPlaceOrder),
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
    title: context.tr(StringKeys.checkoutSignInToOrder),
    child: FilledButton(
      onPressed: () => context.push(Routes.login),
      child: Text(context.tr(StringKeys.authSignIn)),
    ),
  );
}
