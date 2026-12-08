import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';

import '../utils/open_link.dart';

/// HTML written by the store. Its web links open outside the app.
class StoreHtml extends ConsumerWidget {
  const StoreHtml(this.html, {super.key});

  final String html;

  @override
  Widget build(BuildContext context, WidgetRef ref) => HtmlWidget(
    html,
    onTapUrl: (url) async {
      final link = webLink(url);
      if (link == null) return false;
      await openWebLink(context, ref.read(linkOpenerProvider), link);
      return true;
    },
  );
}
