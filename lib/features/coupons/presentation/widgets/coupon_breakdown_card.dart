import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/summary_row.dart';
import '../../domain/entities/coupon.dart';

/// The amounts the server worked out for the cart with the coupon. Nothing is
/// added or subtracted here: each row is one of the server's numbers.
class CouponBreakdownCard extends StatelessWidget {
  const CouponBreakdownCard({super.key, required this.breakdown});

  final CouponBreakdown breakdown;

  @override
  Widget build(BuildContext context) {
    final b = breakdown;
    final saved = context.store.success;
    return Column(
      key: const Key('coupon-breakdown'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SummaryRow(label: 'Cart subtotal', value: formatTaka(b.subTotal)),
        SummaryRow(
          label: 'Eligible subtotal',
          value: formatTaka(b.eligibleSubTotal),
        ),
        // Some lines are not covered: say which get a discount and which none.
        if (b.applied && b.items.any((line) => !line.eligible))
          for (final (i, line) in b.items.indexed)
            SummaryRow(
              label: 'Item ${i + 1} × ${line.quantity}',
              value: line.eligible
                  ? '-${formatTaka(line.discountAmount)}'
                  : 'Not covered',
              valueColor: line.eligible ? saved : null,
            ),
        if (b.discountAmount > 0)
          SummaryRow(
            label: 'Coupon discount',
            value: '-${formatTaka(b.discountAmount)}',
            valueColor: saved,
          ),
        if (b.shippingDiscount > 0)
          SummaryRow(
            label: 'Shipping discount',
            value: '-${formatTaka(b.shippingDiscount)}',
            valueColor: saved,
          ),
        // Delivery is not priced until there is an address; the server leaves
        // it out of the payable amount then.
        SummaryRow(
          label: 'Shipping charge',
          value: b.shippingPending || b.shippingCharge == null
              ? 'Choose an address'
              : formatTaka(b.shippingCharge!),
        ),
        if (b.taxAmount > 0)
          SummaryRow(label: 'Tax', value: formatTaka(b.taxAmount)),
        const Divider(height: Space.xl),
        SummaryRow(
          label: b.shippingPending ? 'Payable (without delivery)' : 'Payable',
          value: formatTaka(b.payableAmount),
          emphasized: true,
        ),
      ],
    );
  }
}
