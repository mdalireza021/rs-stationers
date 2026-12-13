import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../error/failure_mapper.dart';
import '../theme/app_colors.dart';
import '../l10n/l10n.dart';

/// For messages that do not come from a page, such as a notification tap.
final messengerKeyProvider = Provider(
  (ref) => GlobalKey<ScaffoldMessengerState>(),
);

void showMessage(
  BuildContext context,
  String message, {
  SnackBarAction? action,
}) => showMessageOn(ScaffoldMessenger.of(context), message, action: action);

/// For an answer that may arrive after its widget has gone.
void showMessageOn(
  ScaffoldMessengerState messenger,
  String message, {
  SnackBarAction? action,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        // Flutter keeps a snack bar with an action open until dismissed.
        persist: false,
      ),
    );
}

void showError(BuildContext context, Object error) =>
    showMessage(context, mapToFailure(error).message);

/// Asks before something that cannot be undone.
Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.tr(StringKeys.commonKeep)),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: TextButton.styleFrom(foregroundColor: context.colors.error),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
