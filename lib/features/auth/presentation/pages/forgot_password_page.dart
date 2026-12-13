import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/banners.dart';
import '../../../../core/widgets/form_widgets.dart';
import '../../../../core/widgets/layout.dart';
import '../../auth_injection.dart';
import '../../../../core/l10n/l10n.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  var _busy = false;
  var _sent = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
      _sent = false;
    });
    try {
      await ref
          .read(authRepositoryProvider)
          .recoverPassword(_email.text.trim());
      if (mounted) setState(() => _sent = true);
    } catch (error) {
      if (mounted) setState(() => _error = mapToFailure(error).message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FormBody(
        formKey: _form,
        children: [
          Text(
            context.tr(StringKeys.authResetTitle),
            style: context.texts.headlineSmall,
          ),
          Text(context.tr(StringKeys.authResetSubtitle)),
          // The server answers the same for unknown emails, so word it so.
          if (_sent)
            NoticeBanner(
              tone: BannerTone.success,
              message: context.tr(StringKeys.authResetSent),
            ),
          if (_error != null) NoticeBanner(message: _error!),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            autocorrect: false,
            validator: Validators.email,
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: context.tr(StringKeys.commonEmail),
            ),
          ),
          SubmitButton(
            label: context.tr(StringKeys.authSendLink),
            busy: _busy,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
