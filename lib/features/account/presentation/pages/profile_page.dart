import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/form_widgets.dart';
import '../../../../core/widgets/layout.dart';
import '../../../auth/domain/entities/customer_form.dart';
import '../../../auth/presentation/widgets/profile_fields.dart';
import '../../../auth/presentation/widgets/require_sign_in.dart';
import '../../account_injection.dart';
import '../providers/account_providers.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => RequireSignIn(
    title: 'Profile',
    child: Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Consumer(
        builder: (context, ref, _) => AsyncView(
          value: ref.watch(profileProvider),
          onRetry: () => ref.invalidate(profileProvider),
          // Saving reloads the profile; the form starts again from it.
          data: (form) => _ProfileForm(key: ObjectKey(form), form: form),
        ),
      ),
    ),
  );
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({super.key, required this.form});

  final CustomerForm form;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  final _key = GlobalKey<FormState>();
  late final _fields = ProfileFieldsController(widget.form);
  final _password = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fields.email.addListener(_emailEdited);
  }

  var _emailChanged = false;

  void _emailEdited() {
    if (_fields.emailChanged != _emailChanged) {
      setState(() => _emailChanged = _fields.emailChanged);
    }
  }

  @override
  void dispose() {
    _fields.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy || !_key.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(accountRepositoryProvider)
          .updateProfile(
            _fields.build(),
            password: _emailChanged ? _password.text : null,
          );
      if (!mounted) return;
      _password.clear();
      showMessage(context, 'Your profile was saved');
      ref.invalidate(profileProvider);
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
        ProfileFields(controller: _fields, showAddress: true),
        if (_emailChanged)
          PasswordField(
            controller: _password,
            label: 'Current password (to change email)',
            validator: (v) => Validators.required(v, 'Current password'),
          ),
        if (_error != null) NoticeBanner(message: _error!),
        SubmitButton(label: 'Save changes', busy: _busy, onPressed: _save),
      ],
    );
  }
}
