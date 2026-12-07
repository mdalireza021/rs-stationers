import 'package:flutter/material.dart';

import '../../../../core/widgets/state_views.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: const EmptyView(
        icon: Icons.receipt_long_outlined,
        message: 'No orders yet',
      ),
    );
  }
}
