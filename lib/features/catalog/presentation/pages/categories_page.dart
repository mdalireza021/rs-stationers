import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/utils/settled.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/async_view.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/category.dart';
import '../providers/category_providers.dart';
import '../providers/listing_providers.dart';
import '../../../../core/l10n/l10n.dart';

class CategoriesPage extends ConsumerWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr(StringKeys.catalogBrowse)),
          actions: [
            IconButton(
              tooltip: context.tr(StringKeys.commonSearch),
              onPressed: () => context.push(Routes.search),
              icon: const Icon(Icons.search),
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(text: context.tr(StringKeys.navCategories)),
              Tab(text: context.tr(StringKeys.catalogBrands)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            AsyncView(
              value: ref.watch(categoriesProvider),
              onRetry: () => ref.invalidate(categoriesProvider),
              loading: const ListSkeleton(rowHeight: 64),
              data: (categories) => categories.isEmpty
                  ? EmptyView(title: context.tr(StringKeys.catalogNoCategories))
                  : RefreshIndicator(
                      onRefresh: () =>
                          settled(ref.refresh(categoriesProvider.future)),
                      child: ListView.separated(
                        padding: padWithBottomInset(context, Space.lg),
                        itemCount: categories.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: Space.md),
                        itemBuilder: (context, index) => ContentWidth(
                          child: Card(
                            child: _CategoryTile(category: categories[index]),
                          ),
                        ),
                      ),
                    ),
            ),
            AsyncView(
              value: ref.watch(brandsProvider),
              onRetry: () => ref.invalidate(brandsProvider),
              loading: const ListSkeleton(rowHeight: 64),
              data: (brands) => brands.isEmpty
                  ? EmptyView(title: context.tr(StringKeys.catalogNoBrands))
                  : RefreshIndicator(
                      onRefresh: () =>
                          settled(ref.refresh(brandsProvider.future)),
                      child: ListView.separated(
                        padding: padWithBottomInset(context, Space.lg),
                        itemCount: brands.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: Space.md),
                        itemBuilder: (context, index) {
                          final brand = brands[index];
                          return ContentWidth(
                            child: Card(
                              child: ListTile(
                                leading: _Thumb(
                                  url: brand.imageUrl,
                                  initial: brand.name,
                                ),
                                title: Text(brand.name),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () =>
                                    context.push(Routes.brand(brand.brandId)),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A category; its subcategories expand underneath.
class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});

  final Category category;

  @override
  Widget build(BuildContext context) {
    final leading = _Thumb(url: category.imageUrl, initial: category.name);
    void open() => context.push(Routes.category(category.slug));

    if (category.children.isEmpty) {
      return ListTile(
        leading: leading,
        title: Text(category.name),
        trailing: const Icon(Icons.chevron_right),
        onTap: open,
      );
    }
    return ExpansionTile(
      leading: leading,
      title: Text(category.name),
      shape: const Border(),
      children: [
        ListTile(
          title: Text(
            context.tr(StringKeys.catalogAllNamed, {'name': category.name}),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: open,
        ),
        for (final sub in category.children)
          Padding(
            padding: const EdgeInsets.only(left: Space.lg),
            child: _CategoryTile(category: sub),
          ),
      ],
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.url, required this.initial});

  final String? url;
  final String initial;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Corner.sm),
      child: SizedBox.square(
        dimension: 40,
        child: url == null
            ? ColoredBox(
                color: context.colors.primaryContainer,
                child: Center(
                  child: ExcludeSemantics(
                    child: Text(
                      initial.isEmpty ? '' : initial[0].toUpperCase(),
                      style: context.texts.titleMedium?.copyWith(
                        color: context.colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              )
            : AppNetworkImage(url: url),
      ),
    );
  }
}
