import 'package:flutter/material.dart';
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

    final books = ref.watch(addressBookControllerProvider);
    return AsyncView(
      value: books,
      onRetry: () => ref.invalidate(addressBookControllerProvider),
      data: (book) {
        final selected = value?.$2.id;
        // Start with the first saved address, and drop one that was deleted.
        // Not while reloading: an old list may lack the address just added.
        if (!books.isLoading &&
            book.addresses.isNotEmpty &&
            !book.addresses.any((a) => a.id == selected)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) select(book.addresses.first);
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
                      title: Text(address.fullName),
                      subtitle: Text(
                        '${address.phone ?? ''}\n${address.lines}',
                      ),
                    ),
                ],
              ),
            ),
            if (!book.isFull)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: addNew,
                  icon: const Icon(Icons.add),
                  label: const Text('Add new address'),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _GuestAddress extends StatefulWidget {
  const _GuestAddress({required this.initial, required this.onChanged});

  final Address? initial;
  final ValueChanged<Address?> onChanged;

  @override
  State<_GuestAddress> createState() => _GuestAddressState();
}

class _GuestAddressState extends State<_GuestAddress> {
  final _form = GlobalKey<FormState>();
  late final _fields = AddressFieldsController(
    widget.initial ?? const Address(),
  );
  late var _editing = widget.initial == null;

  @override
  void dispose() {
    _fields.dispose();
    super.dispose();
  }

  void _use() {
    if (!_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _editing = false);
    widget.onChanged(_fields.build());
  }

  @override
  Widget build(BuildContext context) {
    if (!_editing) {
      final address = _fields.build();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(address.fullName, style: context.texts.titleSmall),
          Text(address.phone ?? ''),
          Text([address.streetAddress, address.area].nonNulls.join(', ')),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () {
                setState(() => _editing = true);
                widget.onChanged(null);
              },
              child: const Text('Change'),
            ),
          ),
        ],
      );
    }
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Space.lg,
        children: [
          AddressFields(controller: _fields),
          OutlinedButton(
            onPressed: _use,
            child: const Text('Use this address'),
          ),
        ],
      ),
    );
  }
}
