import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/session/session.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/layout.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/presentation/widgets/order_breakdown.dart';
import '../../../../core/l10n/l10n.dart';

/// Shown once after ordering. A guest has no order history, so this is where
/// they note the order number.
class OrderPlacedPage extends StatelessWidget {
  const OrderPlacedPage({super.key, required this.order});

  final Order? order;

  @override
  Widget build(BuildContext context) {
    final order = this.order;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(Space.lg),
          children: [
            ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: Space.xxl),
                  Icon(
                    Icons.check_circle,
                    size: 88,
                    color: context.store.success,
                  ),
                  const SizedBox(height: Space.lg),
                  Text(
                    context.tr(StringKeys.checkoutThanks),
                    textAlign: TextAlign.center,
                    style: context.texts.headlineSmall,
                  ),
                  if (order?.customOrderNumber != null) ...[
                    const SizedBox(height: Space.sm),
                    SelectableText(
                      context.tr(StringKeys.ordersOrderNumber, {
                        'number': order!.customOrderNumber,
                      }),
                      textAlign: TextAlign.center,
                      style: context.texts.titleLarge?.copyWith(
                        color: context.colors.primary,
                      ),
                    ),
                  ],
                  const SizedBox(height: Space.sm),
                  Text(
                    context.tr(StringKeys.checkoutPayOnDelivery),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: Space.xl),
                  if (order != null) OrderBreakdown(order: order),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        child: Consumer(
          builder: (context, ref, _) {
            final id = order?.orderId;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Space.sm,
              children: [
                FilledButton(
                  onPressed: () => context.go(Routes.home),
                  child: Text(context.tr(StringKeys.checkoutContinueShopping)),
                ),
                if (id != null && ref.watch(isSignedInProvider))
                  OutlinedButton(
                    onPressed: () => context.pushReplacement(Routes.order(id)),
                    child: Text(context.tr(StringKeys.checkoutTrackOrder)),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
