import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/session/session.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/theme/theme_mode_provider.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../auth/auth_injection.dart';
import '../providers/account_providers.dart';

class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signedIn = ref.watch(isSignedInProvider);
    final profile = signedIn ? ref.watch(profileProvider).value : null;
    final pages = ref.watch(topicsProvider);
    final topics = pages.value ?? const [];

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: padWithBottomInset(context, Space.lg),
        children: [
          ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Space.md,
              children: [
                if (!signedIn)
                  const _GuestCard()
                else ...[
                  if (profile != null)
                    Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            profile.text('FirstName').isEmpty
                                ? '?'
                                : profile.text('FirstName')[0].toUpperCase(),
                          ),
                        ),
                        title: Text(
                          '${profile.text('FirstName')} '
                          '${profile.text('LastName')}',
                        ),
                        subtitle: Text(profile.text('Email')),
                      ),
                    ),
                  Card(
                    child: Column(
                      children: [
                        _MenuTile(
                          icon: Icons.receipt_long_outlined,
                          title: 'My orders',
                          onTap: () => context.push(Routes.orders),
                        ),
                        _MenuTile(
                          icon: Icons.location_on_outlined,
                          title: 'Addresses',
                          onTap: () => context.push(Routes.addresses),
                        ),
                        _MenuTile(
                          icon: Icons.person_outline,
                          title: 'Profile',
                          onTap: () => context.push(Routes.profile),
                        ),
                        _MenuTile(
                          icon: Icons.lock_outline,
                          title: 'Change password',
                          onTap: () => context.push(Routes.changePassword),
                        ),
                      ],
                    ),
                  ),
                ],
                if (pages.hasError)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.article_outlined),
                      title: const Text('Information pages did not load'),
                      trailing: TextButton(
                        onPressed: () => ref.invalidate(topicsProvider),
                        child: const Text('Retry'),
                      ),
                    ),
                  )
                else if (topics.isNotEmpty)
                  Card(
                    child: Column(
                      children: [
                        for (final topic in topics)
                          if (topic.seName != null)
                            _MenuTile(
                              icon: Icons.article_outlined,
                              title: topic.title,
                              onTap: () =>
                                  context.push(Routes.page(topic.seName!)),
                            ),
                      ],
                    ),
                  ),
                const _AppearanceCard(),
                if (signedIn) const Card(child: _SignOutTile()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AppearanceCard extends ConsumerWidget {
  const _AppearanceCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Space.md,
          children: [
            Text('Appearance', style: context.texts.titleMedium),
            SegmentedButton<ThemeMode>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('System')),
                ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
              ],
              selected: {ref.watch(appThemeModeProvider)},
              onSelectionChanged: (choice) =>
                  ref.read(appThemeModeProvider.notifier).set(choice.single),
            ),
          ],
        ),
      ),
    );
  }
}

class _SignOutTile extends ConsumerStatefulWidget {
  const _SignOutTile();

  @override
  ConsumerState<_SignOutTile> createState() => _SignOutTileState();
}

class _SignOutTileState extends ConsumerState<_SignOutTile> {
  var _busy = false;

  Future<void> _signOut() async {
    final confirmed = await confirmAction(
      context,
      title: 'Sign out?',
      message: 'You can keep browsing as a guest.',
      confirmLabel: 'Sign out',
    );
    if (!confirmed || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(signOutProvider)();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => ListTile(
    leading: _busy
        ? const SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Icon(Icons.logout, color: context.colors.primary),
    title: const Text('Sign out'),
    enabled: !_busy,
    onTap: _signOut,
  );
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon, color: context.colors.primary),
    title: Text(title),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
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
