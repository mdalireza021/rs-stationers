import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/store_html.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/layout.dart';
import '../providers/account_providers.dart';

class TopicPage extends ConsumerWidget {
  const TopicPage({super.key, required this.seName});

  final String seName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(topicProvider(seName));
    return Scaffold(
      appBar: AppBar(title: Text(value.value?.title ?? '')),
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(topicProvider(seName)),
        data: (topic) => SingleChildScrollView(
          padding: const EdgeInsets.all(Space.xl),
          child: ContentWidth(child: StoreHtml(topic.body ?? '')),
        ),
      ),
    );
  }
}
