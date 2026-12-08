import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/feedback.dart';
import '../../domain/entities/cart.dart';
import '../providers/cart_providers.dart';

class CouponSection extends ConsumerStatefulWidget {
  const CouponSection({super.key, required this.coupons});

  final List<AppliedCoupon> coupons;

  @override
  ConsumerState<CouponSection> createState() => _CouponSectionState();
}

class _CouponSectionState extends ConsumerState<CouponSection> {
  final _code = TextEditingController();
  String? _error;
  var _busy = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    final code = _code.text.trim();
    if (!RegExp(r'^[A-Za-z0-9_-]{1,50}$').hasMatch(code)) {
      setState(() => _error = 'Enter a valid coupon code');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(cartControllerProvider.notifier).applyCoupon(code);
      if (mounted) _code.clear();
    } catch (error) {
      if (mounted) setState(() => _error = mapToFailure(error).message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Coupon', style: context.texts.titleMedium),
            const SizedBox(height: Space.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _code,
                    textCapitalization: TextCapitalization.characters,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: 'Coupon code',
                      errorText: _error,
                      isDense: true,
                    ),
                    onSubmitted: (_) => _apply(),
                  ),
                ),
                const SizedBox(width: Space.sm),
                OutlinedButton(
                  onPressed: _busy ? null : _apply,
                  child: const Text('Apply'),
                ),
              ],
            ),
            for (final coupon in widget.coupons)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  coupon.isValid
                      ? Icons.check_circle
                      : Icons.warning_amber_rounded,
                  color: coupon.isValid
                      ? context.store.success
                      : context.store.warning,
                ),
                title: Text(coupon.couponCode),
                subtitle: Text(coupon.message ?? coupon.discountName ?? ''),
                trailing: IconButton(
                  tooltip: 'Remove coupon ${coupon.couponCode}',
                  icon: const Icon(Icons.close),
                  onPressed: () async {
                    try {
                      await ref
                          .read(cartControllerProvider.notifier)
                          .removeCoupon(coupon.couponCode);
                    } catch (error) {
                      if (context.mounted) showError(context, error);
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
