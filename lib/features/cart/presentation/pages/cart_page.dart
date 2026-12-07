import 'package:flutter/material.dart';

import '../../../../core/widgets/state_views.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: const EmptyView(
        icon: Icons.shopping_cart_outlined,
        message: 'Your cart is empty',
      ),
    );
  }
}
