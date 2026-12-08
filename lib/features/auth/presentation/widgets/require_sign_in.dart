import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/session/session.dart';
import '../../../../core/widgets/state_views.dart';

/// Shows [child] to a signed-in customer, and a sign-in prompt to a guest.
/// A session that expires while a page is open ends up here too.
class RequireSignIn extends ConsumerWidget {
  const RequireSignIn({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(isSignedInProvider)) return child;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: EmptyView(
        icon: Icons.lock_outline,
        title: 'Please sign in',
        message: 'This is part of your account.',
        action: FilledButton(
          onPressed: () => context.push(Routes.login),
          child: const Text('Sign in'),
        ),
      ),
    );
  }
}
