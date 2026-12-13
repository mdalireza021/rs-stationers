import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/listing_query.dart';
import '../widgets/listing_view.dart';
import '../../../../core/l10n/l10n.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _controller = TextEditingController();
  Timer? _debounce;
  var _words = '';

  void _search(String text, {bool now = false}) {
    _debounce?.cancel();
    void apply() {
      if (mounted) setState(() => _words = text.trim());
    }

    // Wait for a pause in typing before asking the server.
    now ? apply() : _debounce = Timer(const Duration(milliseconds: 450), apply);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          inputFormatters: [LengthLimitingTextInputFormatter(200)],
          decoration: InputDecoration(
            hintText: context.tr(StringKeys.commonSearchProducts),
            isDense: true,
          ),
          onChanged: _search,
          onSubmitted: (text) => _search(text, now: true),
        ),
        actions: [
          IconButton(
            tooltip: context.tr(StringKeys.commonClear),
            onPressed: () {
              _controller.clear();
              _search('', now: true);
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: _words.length < 2
          ? EmptyView(
              icon: Icons.search,
              title: context.tr(StringKeys.catalogSearchTitle),
              message: context.tr(StringKeys.catalogSearchHint),
            )
          : ListingView(source: ListingSource.search(_words)),
    );
  }
}
