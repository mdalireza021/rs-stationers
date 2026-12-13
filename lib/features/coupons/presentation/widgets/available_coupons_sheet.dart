import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/date_format.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/coupon.dart';
import '../coupon_messages.dart';
import '../providers/coupon_providers.dart';
import '../../../../core/l10n/l10n.dart';

/// Opens the coupons the customer may try; completes with the code they chose.
Future<String?> showAvailableCoupons(BuildContext context) =>
    showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const AvailableCouponsSheet(),
    );

class AvailableCouponsSheet extends ConsumerWidget {
  const AvailableCouponsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coupons = ref.watch(availableCouponsProvider);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scroll) => coupons.when(
        loading: () => const LoadingView(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () => ref.invalidate(availableCouponsProvider),
        ),
        data: (items) => items.isEmpty
            ? EmptyView(
                icon: Icons.local_offer_outlined,
                title: context.tr(StringKeys.couponsNone),
                message: context.tr(StringKeys.couponsNoneHint),
              )
            : ListView.separated(
                controller: scroll,
                padding: const EdgeInsets.fromLTRB(
                  Space.lg,
                  0,
                  Space.lg,
                  Space.xl,
                ),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: Space.md),
                itemBuilder: (context, i) => _CouponTile(coupon: items[i]),
              ),
      ),
    );
  }
}

class _CouponTile extends StatelessWidget {
  const _CouponTile({required this.coupon});

  final AvailableCoupon coupon;

  @override
  Widget build(BuildContext context) {
    final c = coupon;
    final details = <String>[
      if (c.minimumOrderAmount > 0)
        context.tr(StringKeys.couponsMinimumOrder, {
          'amount': formatTaka(c.minimumOrderAmount),
        }),
      if (c.maximumDiscountAmount != null)
        context.tr(StringKeys.couponsUpTo, {
          'amount': formatTaka(c.maximumDiscountAmount!),
        }),
      if (c.expiresAt != null)
        context.tr(StringKeys.couponsExpires, {
          'date': formatDhakaDateTime(c.expiresAt!),
        }),
      context.tr(StringKeys.couponsAppliesTo, {
        'scope': couponScopeLabel(c.applicabilityScope),
      }),
      if (c.firstOrderOnly) context.tr(StringKeys.couponsFirstOrderOnly),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(c.couponCode, style: context.texts.titleMedium),
                ),
                Text(
                  couponValueLabel(c.discountType, c.discountValue),
                  style: context.texts.titleSmall?.copyWith(
                    color: context.store.success,
                  ),
                ),
              ],
            ),
            Text(c.name, style: context.texts.bodyLarge),
            if ((c.description ?? '').isNotEmpty)
              Text(c.description!, style: context.texts.bodySmall),
            const SizedBox(height: Space.sm),
            for (final line in details)
              Text(line, style: context.texts.bodySmall),
            const SizedBox(height: Space.md),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(c.couponCode),
                child: Text(
                  context.tr(StringKeys.couponsUseCode, {'code': c.couponCode}),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
