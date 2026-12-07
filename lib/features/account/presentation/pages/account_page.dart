import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/session/session.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../auth/auth_injection.dart';

class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signedIn = ref.watch(isSignedInProvider);

    Future<void> signOut() async {
      final confirmed = await confirmAction(
        context,
        title: 'Sign out?',
        message: 'You can keep browsing as a guest.',
        confirmLabel: 'Sign out',
      );
      if (confirmed) await ref.read(signOutProvider)();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.all(Space.lg),
        children: [
          ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Space.md,
              children: [
                if (!signedIn)
                  const _GuestCard()
                else
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.logout),
                      title: const Text('Sign out'),
                      onTap: signOut,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GuestCard extends StatelessWidget {
  const _GuestCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Shopping as a guest', style: context.texts.titleLarge),
            const SizedBox(height: Space.sm),
            const Text(
              'Sign in to track orders and save addresses. Your cart and '
              'wishlist come with you.',
            ),
            const SizedBox(height: Space.lg),
            FilledButton(
              onPressed: () => context.push(Routes.login),
              child: const Text('Sign in'),
            ),
            const SizedBox(height: Space.sm),
            OutlinedButton(
              onPressed: () => context.push(Routes.register),
              child: const Text('Create an account'),
            ),
          ],
        ),
      ),
    );
  }
}
