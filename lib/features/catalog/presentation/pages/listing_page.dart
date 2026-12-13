import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/listing_query.dart';
import '../providers/listing_providers.dart';
import '../widgets/listing_view.dart';
import '../../../../core/l10n/l10n.dart';

/// A category or brand.
class ListingPage extends ConsumerWidget {
  const ListingPage({super.key, required this.source});

  final ListingSource? source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final source = this.source;
    if (source == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyView(title: context.tr(StringKeys.commonPageNotFound)),
      );
    }
    final name = ref
        .watch(listingControllerProvider(source))
        .value
        ?.listing
        .name;
    return Scaffold(
      appBar: AppBar(
        title: Text(name ?? ''),
        actions: [
          IconButton(
            tooltip: context.tr(StringKeys.commonSearch),
            onPressed: () => context.push(Routes.search),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: ListingView(source: source),
    );
  }
}
