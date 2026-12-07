import 'package:flutter/material.dart';

import '../../../../core/utils/price_formatter.dart';
import '../../domain/entities/product.dart';
import 'product_image.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: SizedBox.square(
          dimension: 48,
          child: ProductImage(url: product.imageUrl),
        ),
        title: Text(product.name),
        subtitle: Text(
          product.inStock ? product.category : 'Out of stock',
          style: product.inStock
              ? null
              : TextStyle(color: theme.colorScheme.error),
        ),
        trailing: Text(
          formatPrice(product.price),
          style: theme.textTheme.titleMedium,
        ),
      ),
    );
  }
}
