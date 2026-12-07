import 'package:flutter/material.dart';

import '../../../../core/widgets/state_views.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Wishlist')),
    body: const EmptyView(icon: Icons.favorite_border, title: 'Coming soon'),
  );
}
