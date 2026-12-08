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

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) =>
      const RequireSignIn(title: 'Change password', child: _ChangePassword());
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
      showMessage(context, 'Password changed. Other devices were signed out.');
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
      appBar: AppBar(title: const Text('Change password')),
      body: FormBody(
        formKey: _key,
        children: [
          PasswordField(
            controller: _old,
            label: 'Current password',
            validator: (v) => Validators.required(v, 'Current password'),
          ),
          PasswordField(
            controller: _new,
            label: 'New password',
            autofillHint: AutofillHints.newPassword,
            validator: (value) => value == _old.text
                ? 'Choose a different password'
                : Validators.newPassword(value),
          ),
          PasswordField(
            controller: _confirm,
            label: 'Confirm new password',
            autofillHint: AutofillHints.newPassword,
            validator: (value) =>
                value == _new.text ? null : 'Passwords do not match',
            onSubmitted: _submit,
          ),
          if (_error != null) NoticeBanner(message: _error!),
          SubmitButton(
            label: 'Change password',
            busy: _busy,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
