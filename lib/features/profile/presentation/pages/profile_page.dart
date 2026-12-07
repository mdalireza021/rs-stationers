import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/widgets/state_views.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: EmptyView(
        icon: Icons.person_outline,
        message: 'You are not signed in',
        action: FilledButton(
          onPressed: () => context.push(Routes.login),
          child: const Text('Sign in'),
        ),
      ),
    );
  }
}
