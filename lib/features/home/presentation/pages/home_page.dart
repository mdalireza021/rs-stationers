import 'package:flutter/material.dart';

import '../../../../core/widgets/state_views.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Rs Stationers')),
    body: const EmptyView(
      icon: Icons.storefront_outlined,
      title: 'Coming soon',
    ),
  );
}
