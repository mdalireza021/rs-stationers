import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/widgets/state_views.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rs Stationers')),
      body: EmptyView(
        icon: Icons.storefront_outlined,
        message: 'Welcome to Rs Stationers',
        action: FilledButton(
          onPressed: () => context.go(Routes.products),
          child: const Text('Browse products'),
        ),
      ),
    );
  }
}
