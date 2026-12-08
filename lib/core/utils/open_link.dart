import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/feedback.dart';

part 'open_link.g.dart';

typedef LinkOpener = Future<bool> Function(Uri uri);

/// Opens a page outside the app. Tests replace it.
@riverpod
LinkOpener linkOpener(Ref ref) =>
    (uri) => launchUrl(uri, mode: LaunchMode.externalApplication);

/// [url] when it is a web address. Links come from store content, so no other
/// scheme is opened.
Uri? webLink(String? url) {
  final uri = Uri.tryParse(url?.trim() ?? '');
  if (uri == null || uri.host.isEmpty) return null;
  return uri.isScheme('https') || uri.isScheme('http') ? uri : null;
}

Future<void> openWebLink(
  BuildContext context,
  LinkOpener open,
  Uri link,
) async {
  var opened = false;
  try {
    opened = await open(link);
  } catch (_) {
    // Reported below.
  }
  if (!opened && context.mounted) {
    showMessage(context, 'Could not open the link');
  }
}
