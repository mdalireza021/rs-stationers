import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/files/invoice_files.dart';
import 'package:rs_stationers/core/push/local_notifications.dart';
import 'package:rs_stationers/app/app.dart';
import 'package:rs_stationers/features/home/presentation/providers/home_providers.dart';

import 'fake_api.dart';
import 'fake_invoices.dart';
import 'fixtures.dart';

/// Answers every screen needs on launch; [handler] overrides any of them.
FakeApi storeApi([
  FakeReply? Function(String route, RequestOptions request)? handler,
]) => FakeApi(
  (route, request) =>
      handler?.call(route, request) ??
      switch (route) {
        'GET /home/applandingsettings' => FakeReply.ok(<String, dynamic>{}),
        'GET /home/sliders' => FakeReply.ok({'IsEnabled': true, 'Sliders': []}),
        'GET /storefront/collections/featured' => FakeReply.ok(
          pageJson([productJson()]),
        ),
        'GET /storefront/categories' => FakeReply.ok([categoryJson()]),
        'GET /shoppingcart' => FakeReply.ok(cartJson()),
        'GET /wishlist' => FakeReply.ok({'Items': <Object>[]}),
        'GET /topics' => FakeReply.ok(<Object>[]),
        'GET /customer/info' => FakeReply.ok({
          'FirstName': 'Jane',
          'LastName': 'Doe',
          'Email': 'jane@example.com',
          'Phone': '+8801700000000',
        }),
        _ => FakeReply.error(404, ['No fake for $route']),
      },
);

/// Starts the whole app on a phone-sized screen against [api].
Future<void> pumpApp(
  WidgetTester tester,
  FakeApi api, {
  MemoryTokenStore? store,
  List<Override> overrides = const [],
  FakeInvoiceFiles? invoiceFiles,
  FakeNotifications? notifications,
}) async {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        ...fakeOverrides(api, store: store),
        appVersionProvider.overrideWith((ref) async => '1.0.0'),
        invoiceFilesProvider.overrideWithValue(
          invoiceFiles ?? FakeInvoiceFiles(),
        ),
        localNotificationsProvider.overrideWithValue(
          notifications ?? FakeNotifications(),
        ),
        ...overrides,
      ],
      child: const App(),
    ),
  );
  await tester.pumpAndSettle();
}
