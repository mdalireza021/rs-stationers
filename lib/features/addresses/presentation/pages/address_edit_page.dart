import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/form_widgets.dart';
import '../../../../core/widgets/layout.dart';
import '../../../auth/presentation/widgets/require_sign_in.dart';
import '../../domain/entities/address.dart';
import '../providers/address_providers.dart';
import '../widgets/address_fields.dart';

/// Adds an address, or edits the one with [addressId]. Pops with the saved
/// address.
class AddressEditPage extends ConsumerWidget {
  const AddressEditPage({super.key, this.addressId});

  final int? addressId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = addressId;
    final title = id == null ? 'New address' : 'Edit address';
    return RequireSignIn(
      title: title,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: id == null
            ? const _AddressForm(initial: Address())
            : AsyncView(
                value: ref.watch(addressByIdProvider(id)),
                onRetry: () => ref.invalidate(addressByIdProvider(id)),
                data: (address) => _AddressForm(initial: address),
              ),
      ),
    );
  }
}

class _AddressForm extends ConsumerStatefulWidget {
  const _AddressForm({required this.initial});

  final Address initial;

  @override
  ConsumerState<_AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends ConsumerState<_AddressForm> {
  final _key = GlobalKey<FormState>();
  late final _fields = AddressFieldsController(widget.initial);
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _fields.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy || !_key.currentState!.validate()) return;
    // Keep the address book alive while saving.
    final book = ref.listenManual(addressBookControllerProvider, (_, _) {});
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final saved = await ref
          .read(addressBookControllerProvider.notifier)
          .save(_fields.build());
      if (!mounted) return;
      final id = widget.initial.id;
      if (id != null) ref.invalidate(addressByIdProvider(id));
      context.pop(saved);
    } catch (error) {
      if (mounted) setState(() => _error = mapToFailure(error).message);
    } finally {
      book.close();
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FormBody(
      formKey: _key,
      children: [
        AddressFields(controller: _fields),
        if (_error != null) NoticeBanner(message: _error!),
        SubmitButton(label: 'Save address', busy: _busy, onPressed: _save),
      ],
    );
  }
}
