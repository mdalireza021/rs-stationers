import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/summary_row.dart';
import '../../domain/entities/order_totals.dart';
import '../../../../core/l10n/l10n.dart';

/// The rows of a cart, checkout summary or order: one widget for all three.
/// Each row is one of the server's amounts; nothing is worked out here.
class TotalsSummary extends StatelessWidget {
  const TotalsSummary({super.key, required this.totals});

  final OrderTotals totals;

  @override
  Widget build(BuildContext context) {
    final t = totals;
    final saved = context.store.success;
    String money(String amount) => formatAmount(t.currency, amount);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SummaryRow(
          label: context.tr(StringKeys.commonSubtotal),
          value: money(t.itemsSubtotal),
        ),
        if (t.hasProductDiscount)
          SummaryRow(
            label: context.tr(StringKeys.commonDiscount),
            value: '-${money(t.productDiscountTotal)}',
            valueColor: saved,
          ),
        if (t.hasCouponDiscount)
          SummaryRow(
            label: context.tr(StringKeys.checkoutCoupon),
            value: '-${money(t.couponDiscountTotal)}',
            valueColor: saved,
          ),
        // Null delivery is not free: it is not known yet.
        SummaryRow(
          label: context.tr(StringKeys.commonDelivery),
          value: t.shippingTotal == null
              ? context.tr(StringKeys.ordersAtCheckout)
              : t.isShippingFree
              ? context.tr(StringKeys.commonFree)
              : money(t.shippingTotal!),
          valueColor: t.isShippingFree ? saved : null,
        ),
        if (t.hasFee)
          SummaryRow(
            label: context.tr(StringKeys.ordersCodFee),
            value: money(t.feeTotal),
          ),
        if (t.grandTotal != null) ...[
          const Divider(height: Space.xl),
          SummaryRow(
            label: context.tr(StringKeys.commonTotal),
            value: money(t.grandTotal!),
            emphasized: true,
          ),
        ],
      ],
    );
  }
}
