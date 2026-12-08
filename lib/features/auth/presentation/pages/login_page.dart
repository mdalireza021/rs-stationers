import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/error/failure_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/form_widgets.dart';
import '../../../../core/widgets/layout.dart';
import '../../auth_injection.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(signInProvider)(_email.text, _password.text);
      if (mounted) context.pop();
    } catch (error) {
      if (mounted) setState(() => _error = mapToFailure(error).message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _register() async {
    final registered = await context.push<bool>(Routes.register);
    if ((registered ?? false) && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FormBody(
        formKey: _form,
        children: [
          Text('Welcome back', style: context.texts.headlineSmall),
          const Text('Sign in to see your orders and saved addresses.'),
          if (_error != null) NoticeBanner(message: _error!),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            autocorrect: false,
            textInputAction: TextInputAction.next,
            validator: Validators.email,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          PasswordField(
            controller: _password,
            label: 'Password',
            validator: (v) => Validators.required(v, 'Password'),
            onSubmitted: _submit,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => context.push(Routes.forgotPassword),
              child: const Text('Forgot password?'),
            ),
          ),
          SubmitButton(label: 'Sign in', busy: _busy, onPressed: _submit),
          OutlinedButton(
            onPressed: _busy ? null : _register,
            child: const Text('Create an account'),
          ),
        ],
      ),
    );
  }
}
