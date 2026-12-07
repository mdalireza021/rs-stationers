import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/app/app.dart';
import 'package:rs_stationers/features/products/data/datasources/product_mock_data_source.dart';
import 'package:rs_stationers/features/products/products_injection.dart';

void main() {
  testWidgets('opens the product list and then a product', (tester) async {
    // A phone-sized screen; the default test surface is landscape.
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          productDataSourceProvider.overrideWithValue(
            const ProductMockDataSource(delay: Duration.zero),
          ),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Browse products'));
    await tester.pumpAndSettle();
    expect(find.text('A4 Notebook'), findsOneWidget);

    await tester.tap(find.text('A4 Notebook'));
    await tester.pumpAndSettle();
    expect(find.text('Product details'), findsOneWidget);
    expect(find.text('40 in stock'), findsOneWidget);
  });
}
