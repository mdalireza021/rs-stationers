import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/session/session.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/layout.dart';
import '../../domain/entities/coupon.dart';
import '../coupon_messages.dart';
import '../providers/coupon_providers.dart';
import 'available_coupons_sheet.dart';
import 'coupon_breakdown_card.dart';
import '../../../../core/l10n/l10n.dart';

/// The coupon box of the checkout page: enter a code, see the applied coupon
/// and the server's amounts, remove it. [shippingAddressId] is where delivery
/// is priced for; a change of it makes the server check the coupon again.
class CouponSection extends ConsumerStatefulWidget {
  const CouponSection({super.key, required this.shippingAddressId});

  final int? shippingAddressId;

  @override
  ConsumerState<CouponSection> createState() => _CouponSectionState();
}

class _CouponSectionState extends ConsumerState<CouponSection> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _apply([String? code]) async {
    if (code != null) _code.text = code;
    final done = await ref
        .read(couponActionProvider.notifier)
        .apply(_code.text, shippingAddressId: widget.shippingAddressId);
    if (done && mounted) _code.clear();
  }

  Future<void> _choose() async {
    final code = await showAvailableCoupons(context);
    if (code != null && mounted) await _apply(code);
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(isSignedInProvider)) {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.local_offer_outlined),
        title: Text(context.tr(StringKeys.couponsSignIn)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(Routes.login),
      );
    }
    final action = ref.watch(couponActionProvider);
    final applied = ref.watch(appliedCouponProvider(widget.shippingAddressId));
    void retry() =>
        ref.invalidate(appliedCouponProvider(widget.shippingAddressId));

    final Widget body = applied.when(
      skipLoadingOnReload: true,
      loading: () => Padding(
        padding: EdgeInsets.all(Space.md),
        child: LinearProgressIndicator(
          semanticsLabel: context.tr(StringKeys.couponsChecking),
        ),
      ),
      error: (error, _) => _isEmptyCart(error)
          ? const SizedBox.shrink()
          : ErrorView(error: error, onRetry: retry),
      data: (b) => _content(context, b, action),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.md,
      children: [
        body,
        if (action.message != null)
          NoticeBanner(
            message: action.message!,
            tone: action.isError == true
                ? BannerTone.error
                : BannerTone.success,
          ),
      ],
    );
  }

  Widget _content(
    BuildContext context,
    CouponBreakdown b,
    CouponActionState a,
  ) {
    final hasCoupon = b.applied || b.couponError != null;
    if (!hasCoupon) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Space.sm,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Space.sm,
            children: [
              Expanded(
                child: TextField(
                  key: const Key('coupon-code'),
                  controller: _code,
                  enabled: !a.busy,
                  textCapitalization: TextCapitalization.characters,
                  autocorrect: false,
                  maxLength: 50,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _apply(),
                  decoration: InputDecoration(
                    labelText: context.tr(StringKeys.couponsCode),
                    counterText: '',
                  ),
                ),
              ),
              SizedBox(
                height: 56,
                child: SubmitButton(
                  label: context.tr(StringKeys.commonApply),
                  busy: a.busy,
                  onPressed: _apply,
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: a.busy ? null : _choose,
              icon: const Icon(Icons.local_offer_outlined),
              label: Text(context.tr(StringKeys.couponsSeeAvailable)),
            ),
          ),
        ],
      );
    }

    final stale = b.couponError;
    // Name and type are not in the coupon routes: read them from the list.
    final info = ref
        .watch(availableCouponsProvider)
        .value
        ?.where((c) => c.couponCode == b.couponCode)
        .firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.md,
      children: [
        Row(
          children: [
            const Icon(Icons.local_offer),
            const SizedBox(width: Space.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    b.couponCode ?? '',
                    key: const Key('applied-coupon-code'),
                    style: context.texts.titleMedium,
                  ),
                  if (info != null && (info.name).isNotEmpty)
                    Text(info.name, style: context.texts.bodySmall),
                  if (stale == null && info != null)
                    Text(
                      couponValueLabel(info.discountType, info.discountValue),
                      style: context.texts.bodySmall,
                    ),
                ],
              ),
            ),
            TextButton(
              onPressed: a.busy
                  ? null
                  : () => ref
                        .read(couponActionProvider.notifier)
                        .remove(shippingAddressId: widget.shippingAddressId),
              child: a.busy
                  ? SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        semanticsLabel: context.tr(StringKeys.couponsRemoving),
                      ),
                    )
                  : Text(context.tr(StringKeys.commonRemove)),
            ),
          ],
        ),
        if (stale != null)
          NoticeBanner(
            message: context.tr(StringKeys.couponsRemoveToContinue, {
              'message': couponErrorMessage(stale),
            }),
            tone: BannerTone.warning,
          ),
        CouponBreakdownCard(breakdown: b),
      ],
    );
  }
}

/// An empty cart cannot be priced (a plain 400, with no code): there is
/// nothing to show in the coupon box, and nothing the shopper can fix here.
bool _isEmptyCart(Object error) {
  final failure = mapToFailure(error);
  return failure is ValidationFailure &&
      failure.message.toLowerCase().contains('cart is empty');
}
