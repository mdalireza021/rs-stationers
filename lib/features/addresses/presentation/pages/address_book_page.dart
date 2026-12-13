import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/presentation/widgets/require_sign_in.dart';
import '../../domain/entities/address.dart';
import '../providers/address_providers.dart';
import '../../../../core/l10n/l10n.dart';

class AddressBookPage extends StatelessWidget {
  const AddressBookPage({super.key});

  @override
  Widget build(BuildContext context) => RequireSignIn(
    title: context.tr(StringKeys.accountAddresses),
    child: _AddressBook(),
  );
}

class _AddressBook extends ConsumerWidget {
  const _AddressBook();

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Address address,
  ) async {
    final controller = ref.read(addressBookControllerProvider.notifier);
    final confirmed = await confirmAction(
      context,
      title: context.tr(StringKeys.addressesDeleteTitle),
      message: context.tr(StringKeys.addressesDeleteMessage),
      confirmLabel: context.tr(StringKeys.commonDelete),
    );
    if (!confirmed) return;
    try {
      await controller.delete(address.id!);
    } catch (error) {
      if (context.mounted) showError(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(addressBookControllerProvider);
    final book = value.value;
    return Scaffold(
      appBar: AppBar(title: Text(context.tr(StringKeys.accountAddresses))),
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(addressBookControllerProvider),
        loading: const ListSkeleton(rows: 3, rowHeight: 120),
        data: (book) => book.addresses.isEmpty
            ? EmptyView(
                icon: Icons.location_on_outlined,
                title: context.tr(StringKeys.addressesEmptyTitle),
                message: context.tr(StringKeys.addressesEmptyMessage),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(Space.lg),
                itemCount: book.addresses.length,
                separatorBuilder: (_, _) => const SizedBox(height: Space.md),
                itemBuilder: (context, index) {
                  final address = book.addresses[index];
                  return ContentWidth(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          Space.lg,
                          Space.lg,
                          Space.sm,
                          Space.sm,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              address.isDefaultAddress
                                  ? context.tr(
                                      StringKeys.addressesTypeDefault,
                                      {'type': address.typeLabel},
                                    )
                                  : address.typeLabel,
                              style: context.texts.labelMedium,
                            ),
                            Text(
                              address.fullName ?? '',
                              style: context.texts.titleMedium,
                            ),
                            Text(address.phone ?? ''),
                            const SizedBox(height: Space.xs),
                            Text(address.lines),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () =>
                                      context.push(Routes.address(address.id!)),
                                  child: Text(
                                    context.tr(StringKeys.commonEdit),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      _delete(context, ref, address),
                                  child: Text(
                                    context.tr(StringKeys.commonDelete),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
      bottomNavigationBar: book == null
          ? null
          : BottomActionBar(
              child: FilledButton.icon(
                onPressed: book.isFull
                    ? null
                    : () => context.push(Routes.newAddress),
                icon: const Icon(Icons.add),
                label: Text(
                  book.isFull
                      ? context.tr(StringKeys.addressesBookFull, {
                          'max': book.maxAddresses,
                        })
                      : context.tr(StringKeys.addressesAdd),
                ),
              ),
            ),
    );
  }
}
