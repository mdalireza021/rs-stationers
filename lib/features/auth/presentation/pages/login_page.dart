import 'package:flutter/material.dart';

import '../../../../core/widgets/state_views.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: const EmptyView(
        icon: Icons.lock_outline,
        message: 'Sign in is not built yet',
      ),
    );
  }
}
