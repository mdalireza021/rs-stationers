import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failure_mapper.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/session/session.dart';
import '../../catalog_injection.dart';
import '../../domain/entities/listing.dart';
import '../../domain/entities/listing_query.dart';
import '../../domain/entities/brand.dart';
import '../../domain/entities/product_summary.dart';
import '../../../../core/l10n/language_provider.dart';

part 'listing_providers.g.dart';

@Riverpod(keepAlive: true)
Future<List<Brand>> brands(Ref ref) {
  ref.watch(sessionProvider);
  // The server translates this text.
  ref.watch(selectedLanguageProvider);
  return ref.watch(catalogRepositoryProvider).getBrands();
}

@riverpod
class ListingQueryController extends _$ListingQueryController {
  @override
  ListingQuery build(ListingSource source) => const ListingQuery();

  void apply(ListingQuery query) => state = query;
}

/// The pages loaded so far.
class ListingState {
  const ListingState({
    required this.listing,
    required this.items,
    required this.page,
    this.loadingMore = false,
    this.loadMoreError,
  });

  /// The first page: title, subcategories and filter choices.
  final Listing listing;
  final List<ProductSummary> items;
  final int page;
  final bool loadingMore;
  final Failure? loadMoreError;

  bool get hasMore => page < listing.products.totalPages;
}

@riverpod
class ListingController extends _$ListingController {
  @override
  Future<ListingState> build(ListingSource source) async {
    ref.watch(sessionProvider);
    // The server translates this text.
    ref.watch(selectedLanguageProvider);
    final query = ref.watch(listingQueryControllerProvider(source));
    final listing = await ref
        .watch(catalogRepositoryProvider)
        .getListing(source, query, page: 1);
    return ListingState(
      listing: listing,
      items: listing.products.items,
      page: 1,
    );
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (state.isLoading ||
        current == null ||
        current.loadingMore ||
        !current.hasMore) {
      return;
    }
    final loading = ListingState(
      listing: current.listing,
      items: current.items,
      page: current.page,
      loadingMore: true,
    );
    state = AsyncData(loading);

    ListingState next;
    try {
      final listing = await ref
          .read(catalogRepositoryProvider)
          .getListing(
            source,
            ref.read(listingQueryControllerProvider(source)),
            page: current.page + 1,
          );
      next = ListingState(
        listing: current.listing,
        items: [...current.items, ...listing.products.items],
        page: current.page + 1,
      );
    } catch (error) {
      next = ListingState(
        listing: current.listing,
        items: current.items,
        page: current.page,
        loadMoreError: mapToFailure(error),
      );
    }
    // Drop the answer if the sort or filters changed in the meantime.
    if (ref.mounted && identical(state.value, loading) && !state.isLoading) {
      state = AsyncData(next);
    }
  }
}
