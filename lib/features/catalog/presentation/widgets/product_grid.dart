import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../domain/entities/product_summary.dart';
import 'product_card.dart';

/// Two columns on phones, more as the screen widens. The tile grows with the
/// text size so large fonts do not overflow.
class _GridDelegate {
  static SliverGridDelegate of(BuildContext context, double width) {
    final columns = (width / 200).floor().clamp(2, 6);
    final tile = (width - Space.md * (columns - 1)) / columns;
    final text = MediaQuery.textScalerOf(context).scale(112);
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: columns,
      crossAxisSpacing: Space.md,
      mainAxisSpacing: Space.md,
      mainAxisExtent: tile + text + Space.xl,
    );
  }
}

class SliverProductGrid extends StatelessWidget {
  const SliverProductGrid({
    super.key,
    required this.products,
    required this.onTap,
    this.onUnavailable,
  });

  final List<ProductSummary> products;
  final void Function(ProductSummary product) onTap;

  /// Called when a card finds its product is no longer sold.
  final VoidCallback? onUnavailable;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsets.symmetric(horizontal: Space.lg),
    sliver: SliverLayoutBuilder(
      builder: (context, constraints) => SliverGrid.builder(
        gridDelegate: _GridDelegate.of(context, constraints.crossAxisExtent),
        itemCount: products.length,
        itemBuilder: (context, index) => ProductCard(
          // The card follows its product when the list is sorted or filtered.
          key: ValueKey(products[index].productId),
          product: products[index],
          onTap: () => onTap(products[index]),
          onUnavailable: onUnavailable,
        ),
      ),
    ),
  );
}

class SliverProductGridSkeleton extends StatelessWidget {
  const SliverProductGridSkeleton({super.key, this.count = 6});

  final int count;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsets.symmetric(horizontal: Space.lg),
    sliver: SliverLayoutBuilder(
      builder: (context, constraints) => SliverGrid.builder(
        gridDelegate: _GridDelegate.of(context, constraints.crossAxisExtent),
        itemCount: count,
        itemBuilder: (_, _) => const Skeleton(radius: Corner.lg),
      ),
    ),
  );
}
