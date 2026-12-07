import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/utils/price_formatter.dart';
import '../../../../core/widgets/state_views.dart';
import '../providers/product_providers.dart';
import '../widgets/product_image.dart';

class ProductDetailPage extends ConsumerWidget {
  const ProductDetailPage({super.key, required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = productDetailProvider(productId);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Product details')),
      body: ref
          .watch(provider)
          .when(
            skipLoadingOnRefresh: false,
            loading: () => const LoadingView(),
            error: (error, _) => ErrorView(
              message: mapToFailure(error).message,
              onRetry: () => ref.invalidate(provider),
            ),
            data: (product) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: ProductImage(url: product.imageUrl),
                ),
                const SizedBox(height: 16),
                Text(product.name, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  formatPrice(product.price),
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  product.inStock
                      ? '${product.stock} in stock'
                      : 'Out of stock',
                ),
                const SizedBox(height: 16),
                Text(product.description),
              ],
            ),
          ),
    );
  }
}
