import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/form_widgets.dart';
import '../../../../core/widgets/layout.dart';
import '../../auth_injection.dart';
import '../../domain/entities/customer_form.dart';
import '../providers/auth_providers.dart';
import '../widgets/profile_fields.dart';
import '../../../../core/l10n/l10n.dart';

class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr(StringKeys.authCreateAccount))),
      body: AsyncView(
        value: ref.watch(registerFormProvider),
        onRetry: () => ref.invalidate(registerFormProvider),
        data: (form) => _RegisterForm(form: form),
      ),
    );
  }
}

class _RegisterForm extends ConsumerStatefulWidget {
  const _RegisterForm({required this.form});

  final CustomerForm form;

  @override
  ConsumerState<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<_RegisterForm> {
  final _key = GlobalKey<FormState>();
  late final _fields = ProfileFieldsController(widget.form);
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _fields.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_key.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(registerProvider)(_fields.build(), _password.text);
      if (mounted) context.pop(true);
    } catch (error) {
      if (mounted) setState(() => _error = mapToFailure(error).message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FormBody(
      formKey: _key,
      children: [
        Text(
          context.tr(StringKeys.authJoin),
          style: context.texts.headlineSmall,
        ),
        ProfileFields(controller: _fields),
        PasswordField(
          controller: _password,
          label: context.tr(StringKeys.commonPassword),
          autofillHint: AutofillHints.newPassword,
          validator: Validators.newPassword,
        ),
        PasswordField(
          controller: _confirm,
          label: context.tr(StringKeys.authConfirmPassword),
          autofillHint: AutofillHints.newPassword,
          validator: (value) => value == _password.text
              ? null
              : context.tr(StringKeys.authPasswordsDoNotMatch),
          onSubmitted: _submit,
        ),
        // Next to the button, where the shopper is looking.
        if (_error != null) NoticeBanner(message: _error!),
        SubmitButton(
          label: context.tr(StringKeys.authCreateAccount),
          busy: _busy,
          onPressed: _submit,
        ),
      ],
    );
  }
}
