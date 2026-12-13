import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/form_widgets.dart';
import '../../../../core/widgets/layout.dart';
import '../../../auth/presentation/widgets/require_sign_in.dart';
import '../../account_injection.dart';
import '../../../../core/l10n/l10n.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) => RequireSignIn(
    title: context.tr(StringKeys.accountChangePassword),
    child: _ChangePassword(),
  );
}

class _ChangePassword extends ConsumerStatefulWidget {
  const _ChangePassword();

  @override
  ConsumerState<_ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends ConsumerState<_ChangePassword> {
  final _key = GlobalKey<FormState>();
  final _old = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _old.dispose();
    _new.dispose();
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
      await ref.read(changePasswordProvider)(_old.text, _new.text);
      if (!mounted) return;
      showMessage(context, context.tr(StringKeys.accountPasswordChanged));
      context.pop();
    } catch (error) {
      if (mounted) setState(() => _error = mapToFailure(error).message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr(StringKeys.accountChangePassword))),
      body: FormBody(
        formKey: _key,
        children: [
          PasswordField(
            controller: _old,
            label: context.tr(StringKeys.accountCurrentPassword),
            validator: (v) => Validators.required(
              v,
              context.tr(StringKeys.accountCurrentPassword),
            ),
          ),
          PasswordField(
            controller: _new,
            label: context.tr(StringKeys.accountNewPassword),
            autofillHint: AutofillHints.newPassword,
            validator: (value) => value == _old.text
                ? context.tr(StringKeys.accountChooseDifferentPassword)
                : Validators.newPassword(value),
          ),
          PasswordField(
            controller: _confirm,
            label: context.tr(StringKeys.accountConfirmNewPassword),
            autofillHint: AutofillHints.newPassword,
            validator: (value) => value == _new.text
                ? null
                : context.tr(StringKeys.authPasswordsDoNotMatch),
            onSubmitted: _submit,
          ),
          if (_error != null) NoticeBanner(message: _error!),
          SubmitButton(
            label: context.tr(StringKeys.accountChangePassword),
            busy: _busy,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
