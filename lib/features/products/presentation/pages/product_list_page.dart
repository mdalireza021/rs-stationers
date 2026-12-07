import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/error/failure_mapper.dart';
import '../../../../core/widgets/state_views.dart';
import '../providers/product_providers.dart';
import '../widgets/product_card.dart';

class ProductListPage extends ConsumerWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: products.when(
        skipLoadingOnRefresh: false,
        loading: () => const LoadingView(),
        error: (error, _) => ErrorView(
          message: mapToFailure(error).message,
          onRetry: () => ref.invalidate(productListProvider),
        ),
        data: (items) => items.isEmpty
            ? const EmptyView(message: 'No products yet')
            : RefreshIndicator(
                onRefresh: () => ref.refresh(productListProvider.future),
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: items.length,
                  itemBuilder: (context, index) => ProductCard(
                    product: items[index],
                    onTap: () =>
                        context.go(Routes.productDetail(items[index].id)),
                  ),
                ),
              ),
      ),
    );
  }
}
