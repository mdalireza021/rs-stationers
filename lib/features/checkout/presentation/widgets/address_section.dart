import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/session/session.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../addresses/domain/entities/address.dart';
import '../../../addresses/presentation/providers/address_providers.dart';
import '../../../addresses/presentation/widgets/address_fields.dart';
import '../../domain/entities/checkout_form.dart';
import '../providers/checkout_providers.dart';
import '../../../../core/l10n/l10n.dart';

/// A titled block of the checkout page.
class CheckoutSection extends StatelessWidget {
  const CheckoutSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: context.texts.titleMedium),
          ),
          const SizedBox(height: Space.md),
          child,
        ],
      ),
    ),
  );
}

/// Picks a saved address (signed in) or collects one (guest). Reports the
/// choice with the address's details, which pricing delivery needs.
class AddressSection extends ConsumerWidget {
  const AddressSection({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final (CheckoutAddress, Address)? value;
  final ValueChanged<(CheckoutAddress, Address)?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(isSignedInProvider)) {
      return _GuestAddress(
        initial: value?.$2,
        onChanged: (address) => onChanged(
          address == null ? null : (CheckoutAddress.typed(address), address),
        ),
      );
    }

    void select(Address address) =>
        onChanged((CheckoutAddress.saved(address.id!), address));

    Future<void> addNew() async {
      final saved = await context.push<Address>(Routes.newAddress);
      if (saved != null) select(saved);
    }

    Future<void> edit(int id) async {
      final saved = await context.push<Address>(Routes.address(id));
      if (saved == null || !context.mounted) return;
      // The summary is keyed by the id, which did not change.
      ref.invalidate(checkoutSummaryProvider);
    }

    final books = ref.watch(addressBookControllerProvider);
    return AsyncView(
      value: books,
      onRetry: () => ref.invalidate(addressBookControllerProvider),
      data: (book) {
        final selected = value?.$2.id;
        final current = book.addresses
            .where((a) => a.id == selected)
            .firstOrNull;
        // Start with the default address, drop one that was deleted and take
        // up the changes to an edited one.
        // Not while reloading: an old list may lack the address just added.
        if (!books.isLoading &&
            book.addresses.isNotEmpty &&
            (current == null || current != value?.$2)) {
          final next =
              current ??
              book.addresses.where((a) => a.isDefaultAddress).firstOrNull ??
              book.addresses.first;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) select(next);
          });
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RadioGroup<int>(
              groupValue: selected,
              onChanged: (id) =>
                  select(book.addresses.firstWhere((a) => a.id == id)),
              child: Column(
                children: [
                  for (final address in book.addresses)
                    RadioListTile<int>(
                      contentPadding: EdgeInsets.zero,
                      value: address.id!,
                      title: Text(address.fullName ?? ''),
                      subtitle: Text(
                        '${address.phone ?? ''}\n${address.lines}',
                      ),
                    ),
                ],
              ),
            ),
            Wrap(
              spacing: Space.sm,
              children: [
                if (current != null)
                  TextButton.icon(
                    onPressed: () => edit(current.id!),
                    icon: const Icon(Icons.edit_outlined),
                    label: Text(context.tr(StringKeys.checkoutEditSelected)),
                  ),
                if (!book.isFull)
                  TextButton.icon(
                    onPressed: addNew,
                    icon: const Icon(Icons.add),
                    label: Text(context.tr(StringKeys.checkoutAddNewAddress)),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _GuestAddress extends ConsumerStatefulWidget {
  const _GuestAddress({required this.initial, required this.onChanged});

  final Address? initial;
  final ValueChanged<Address?> onChanged;

  @override
  ConsumerState<_GuestAddress> createState() => _GuestAddressState();
}

class _GuestAddressState extends ConsumerState<_GuestAddress> {
  final _form = GlobalKey<FormState>();

  /// Made once the blank form arrives, and kept while it is read again.
  AddressFieldsController? _fields;
  late var _editing = widget.initial == null;

  @override
  void dispose() {
    _fields?.dispose();
    super.dispose();
  }

  void _use() {
    if (!_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _editing = false);
    widget.onChanged(_fields!.build());
  }

  @override
  Widget build(BuildContext context) {
    final chosen = widget.initial;
    if (!_editing && chosen != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(chosen.fullName ?? '', style: context.texts.titleSmall),
          Text(chosen.phone ?? ''),
          Text(chosen.lines),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () {
                // Start from what was chosen.
                _fields ??= AddressFieldsController(chosen);
                setState(() => _editing = true);
                widget.onChanged(null);
              },
              child: Text(context.tr(StringKeys.commonChange)),
            ),
          ),
        ],
      );
    }
    return AsyncView(
      value: ref.watch(addressFormProvider(null)),
      onRetry: () => ref.invalidate(addressFormProvider(null)),
      data: (form) => Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Space.lg,
          children: [
            AddressFields(
              controller: _fields ??= AddressFieldsController(form.address),
              form: form,
            ),
            OutlinedButton(
              onPressed: _use,
              child: Text(context.tr(StringKeys.checkoutUseAddress)),
            ),
          ],
        ),
      ),
    );
  }
}
