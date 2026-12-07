import 'package:flutter/material.dart';

import '../../../../core/widgets/state_views.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Categories')),
    body: const EmptyView(icon: Icons.grid_view_outlined, title: 'Coming soon'),
  );
}
