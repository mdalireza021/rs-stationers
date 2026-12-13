import 'package:material_ui/material_ui.dart';

import '../../../orders/presentation/widgets/totals_summary.dart';
import '../../domain/entities/coupon.dart';

/// The amounts the server worked out for the cart with the coupon: the same
/// summary rows as the cart and the order.
class CouponBreakdownCard extends StatelessWidget {
  const CouponBreakdownCard({super.key, required this.breakdown});

  final CouponBreakdown breakdown;

  @override
  Widget build(BuildContext context) {
    final totals = breakdown.totals;
    if (totals == null) return const SizedBox.shrink();
    return KeyedSubtree(
      key: const Key('coupon-breakdown'),
      child: TotalsSummary(totals: totals),
    );
  }
}
