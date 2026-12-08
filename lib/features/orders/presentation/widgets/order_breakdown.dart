import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/summary_row.dart';
import '../../domain/entities/order.dart';

/// The items and totals of a checkout summary or an order.
class OrderBreakdown extends StatelessWidget {
  const OrderBreakdown({super.key, required this.order, this.onOpenItem});

  final Order order;
  final void Function(OrderItem item)? onOpenItem;

  @override
  Widget build(BuildContext context) {
    final saved = context.store.success;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final item in order.items)
              InkWell(
                onTap: onOpenItem == null ? null : () => onOpenItem!(item),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(Corner.sm),
                        child: SizedBox.square(
                          dimension: 52,
                          child: AppNetworkImage(
                            url: item.pictureUrl,
                            fallbackIcon: Icons.edit_note,
                          ),
                        ),
                      ),
                      const SizedBox(width: Space.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.productName,
                              style: context.texts.titleSmall,
                            ),
                            if ((item.attributeInfo ?? '').isNotEmpty)
                              Text(
                                item.attributeInfo!,
                                style: context.texts.bodySmall,
                              ),
                            Text(
                              '${item.quantity} × '
                              '${item.formattedUnitPrice ?? ''}',
                              style: context.texts.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: Space.sm),
                      Text(item.formattedSubTotal ?? ''),
                    ],
                  ),
                ),
              ),
            const Divider(height: Space.xl),
            SummaryRow(label: 'Subtotal', value: order.formattedSubTotal ?? ''),
            if ((order.subTotalDiscount ?? 0) > 0)
              SummaryRow(
                label: 'Subtotal discount',
                value: '-${order.formattedSubTotalDiscount ?? ''}',
                valueColor: saved,
              ),
            SummaryRow(label: 'Delivery', value: order.formattedShipping ?? ''),
            if ((order.paymentMethodAdditionalFee ?? 0) > 0)
              SummaryRow(
                label: 'Cash on delivery fee',
                value: order.formattedPaymentMethodAdditionalFee ?? '',
              ),
            if ((order.discount ?? 0) > 0)
              SummaryRow(
                label: 'Discount',
                value: '-${order.formattedDiscount ?? ''}',
                valueColor: saved,
              ),
            for (final discount in order.discounts)
              Text(
                [
                  discount.name,
                  discount.couponCode,
                  discount.formattedAmount,
                ].nonNulls.join(' · '),
                style: context.texts.bodySmall?.copyWith(color: saved),
              ),
            const Divider(height: Space.xl),
            SummaryRow(
              label: 'Total',
              value: order.formattedOrderTotal ?? '',
              emphasized: true,
            ),
          ],
        ),
      ),
    );
  }
}
