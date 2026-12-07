import 'package:flutter/material.dart';

import '../../../../core/widgets/state_views.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Account')),
    body: const EmptyView(icon: Icons.person_outline, title: 'Coming soon'),
  );
}
