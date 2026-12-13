import 'package:material_ui/material_ui.dart';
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
import '../../../../core/l10n/l10n.dart';

/// Adds an address, or edits the one with [addressId]. Pops with the saved
/// address.
class AddressEditPage extends ConsumerWidget {
  const AddressEditPage({super.key, this.addressId});

  final int? addressId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = addressId;
    final title = id == null
        ? context.tr(StringKeys.addressesNew)
        : context.tr(StringKeys.addressesEdit);
    return RequireSignIn(
      title: title,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: AsyncView(
          value: ref.watch(addressFormProvider(id)),
          onRetry: () => ref.invalidate(addressFormProvider(id)),
          data: (form) => _AddressForm(form: form),
        ),
      ),
    );
  }
}

class _AddressForm extends ConsumerStatefulWidget {
  const _AddressForm({required this.form});

  final AddressForm form;

  @override
  ConsumerState<_AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends ConsumerState<_AddressForm> {
  final _key = GlobalKey<FormState>();
  late final _fields = AddressFieldsController(widget.form.address);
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
      final id = widget.form.address.id;
      if (id != null) ref.invalidate(addressFormProvider(id));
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
        AddressFields(
          controller: _fields,
          form: widget.form,
          showDefault: true,
        ),
        if (_error != null) NoticeBanner(message: _error!),
        SubmitButton(
          label: context.tr(StringKeys.addressesSave),
          busy: _busy,
          onPressed: _save,
        ),
      ],
    );
  }
}
