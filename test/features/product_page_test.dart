import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rs_stationers/app/router/routes.dart';
import 'package:rs_stationers/core/theme/app_theme.dart';
import 'package:rs_stationers/features/product/presentation/pages/product_page.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

Future<void> pumpProduct(
  WidgetTester tester,
  Map<String, dynamic> details,
) async {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final api = storeApi(
    (route, _) => route == 'GET /storefront/products/canvas-sneaker'
        ? FakeReply.ok(details)
        : null,
  );
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const ProductPage(slug: 'canvas-sneaker'),
      ),
      GoRoute(
        path: Routes.cart,
        builder: (_, _) => const Scaffold(body: Text('Cart page')),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: fakeOverrides(api),
      child: MaterialApp.router(theme: AppTheme.light, routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the store name above the product, all in one scroll', (
    tester,
  ) async {
    await pumpProduct(tester, {
      ...detailsJson(),
      'Images': [
        {'Url': ''},
        {'Url': ''},
        {'Url': ''},
      ],
    });

    final title = tester.widget<Text>(
      find.descendant(
        of: find.byType(SliverAppBar),
        matching: find.text('Rs Stationers'),
      ),
    );
    expect(title.maxLines, 1);
    expect(find.text('Product details'), findsOneWidget);
    expect(find.text('Canvas Sneaker'), findsOneWidget);
    expect(find.text('In stock'), findsOneWidget);

    expect(find.bySemanticsLabel('Picture 1 of 3'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Show picture 3'));
    await tester.pumpAndSettle();
    expect(find.text('3 / 3'), findsOneWidget);
  });

  testWidgets('folds a long description behind Read more', (tester) async {
    await pumpProduct(tester, {
      ...detailsJson(),
      'Description': List.filled(30, '<p>Smooth writing paper.</p>').join(),
    });

    await tester.scrollUntilVisible(find.text('Read more'), 200);
    await tester.ensureVisible(find.text('Read more'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Read more'));
    await tester.pumpAndSettle();
    expect(find.text('Show less'), findsOneWidget);
  });
}
