import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/catalog/domain/entities/listing_query.dart';
import 'package:rs_stationers/features/catalog/presentation/providers/listing_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

Map<String, dynamic> listingJson(int page, {int totalPages = 2}) => pageJson(
  [productJson(id: page, name: 'Product $page')],
  page: page,
  totalPages: totalPages,
  total: totalPages,
);

const filtersJson = {'PriceRange': null, 'Brands': [], 'Attributes': []};

void main() {
  const source = ListingSource.category('notebooks');

  test('sends only the chosen filters, grouped by attribute', () {
    expect(const ListingQuery().toParameters(), isEmpty);
    expect(
      const ListingQuery(
        sort: ProductSort.priceLowToHigh,
        priceMin: 10,
        brandIds: {1, 2},
        attributes: {'colour:red', 'size:a4', 'colour:blue'},
      ).toParameters(),
      {
        'SortBy': 'priceAsc',
        'PriceMin': '10',
        'BrandIds': '1,2',
        'Attributes': ['colour:red,blue', 'size:a4'],
      },
    );
  });

  test('appends pages and restarts when the sort changes', () async {
    final api = FakeApi(
      (route, request) => switch (route) {
        'GET /storefront/categories/notebooks' => FakeReply.ok({
          'CategoryId': 4,
          'Name': 'Notebooks',
          'Slug': 'notebooks',
        }),
        'GET /storefront/filters' => FakeReply.ok(filtersJson),
        _ => FakeReply.ok(
          listingJson(request.queryParameters['PageNumber'] as int),
        ),
      },
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    final provider = listingControllerProvider(source);
    container.listen(provider, (_, _) {});

    final first = await container.read(provider.future);
    expect(first.listing.name, 'Notebooks');
    expect(
      api.requests
          .singleWhere((r) => r.path == '/storefront/filters')
          .queryParameters,
      {'CategoryId': 4},
    );
    await container.read(provider.notifier).loadMore();
    await container.read(provider.notifier).loadMore();

    expect(container.read(provider).value!.items.map((p) => p.name), [
      'Product 1',
      'Product 2',
    ]);
    // The heading and filters come with the first page only.
    expect(api.requests, hasLength(4));

    container
        .read(listingQueryControllerProvider(source).notifier)
        .apply(const ListingQuery(sort: ProductSort.newest));
    await container.read(provider.future);

    expect(container.read(provider).value!.items, hasLength(1));
    expect(
      api.requests
          .lastWhere((r) => r.path.endsWith('/products'))
          .queryParameters['SortBy'],
      'newest',
    );
  });

  testWidgets('searches after typing and lists results', (tester) async {
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /storefront/products' => FakeReply.ok(
          listingJson(1, totalPages: 1),
        ),
        'GET /storefront/filters' => FakeReply.ok(filtersJson),
        _ => null,
      },
    );
    await pumpApp(tester, api);

    await tester.tap(find.text('Search products'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'note');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Product 1'), findsOneWidget);
    expect(find.text('1 product'), findsOneWidget);
    expect(
      api.requests
          .singleWhere((r) => r.path == '/storefront/products')
          .queryParameters['Search'],
      'note',
    );
  });
}
