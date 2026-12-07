import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/catalog/domain/entities/listing_query.dart';
import 'package:rs_stationers/features/catalog/presentation/providers/listing_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

Map<String, dynamic> listingJson(int page, {int totalPages = 2}) => {
  'Name': 'Notebooks',
  'Products': {
    'Items': [productJson(id: page, name: 'Product $page')],
    'PageNumber': page,
    'TotalItems': totalPages,
    'TotalPages': totalPages,
  },
  'Filters': {'PriceRange': null, 'Manufacturers': [], 'Specifications': []},
};

void main() {
  const source = ListingSource.category(4);

  test('sends only the chosen filters', () {
    expect(const ListingQuery().toParameters(), isEmpty);
    expect(
      const ListingQuery(
        sort: ProductSort.priceLowToHigh,
        priceMin: 10,
        brandIds: {1, 2},
        specs: {'Material:Canvas'},
      ).toParameters(),
      {
        'OrderBy': 10,
        'PriceMin': 10,
        'ManufacturerIds': '1,2',
        'Spec': ['Material:Canvas'],
      },
    );
  });

  test('appends pages and restarts when the sort changes', () async {
    final api = FakeApi(
      (_, request) => FakeReply.ok(
        listingJson(request.queryParameters['PageNumber'] as int),
      ),
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    final provider = listingControllerProvider(source);
    container.listen(provider, (_, _) {});

    await container.read(provider.future);
    await container.read(provider.notifier).loadMore();
    await container.read(provider.notifier).loadMore();

    expect(container.read(provider).value!.items.map((p) => p.name), [
      'Product 1',
      'Product 2',
    ]);
    expect(api.requests, hasLength(2));

    container
        .read(listingQueryControllerProvider(source).notifier)
        .apply(const ListingQuery(sort: ProductSort.newest));
    await container.read(provider.future);

    expect(container.read(provider).value!.items, hasLength(1));
    expect(api.requests.last.queryParameters['OrderBy'], 15);
  });

  testWidgets('searches after typing and lists results', (tester) async {
    final api = storeApi(
      (route, _) => route == 'GET /catalog/search'
          ? FakeReply.ok(listingJson(1, totalPages: 1))
          : null,
    );
    await pumpApp(tester, api);

    await tester.tap(find.text('Search products'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'note');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Product 1'), findsOneWidget);
    expect(find.text('1 product'), findsOneWidget);
  });
}
