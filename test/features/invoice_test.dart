import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_filex/open_filex.dart';
import 'package:rs_stationers/core/files/invoice_files.dart';
import 'package:rs_stationers/core/session/session.dart';

import '../support/fake_api.dart';
import '../support/fake_invoices.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

final _pdf = utf8.encode('%PDF-1.7 test');

Future<void> _openOrder(
  WidgetTester tester,
  FakeApi api,
  FakeInvoiceFiles files,
  FakeNotifications notifications,
) async {
  await pumpApp(
    tester,
    api,
    store: MemoryTokenStore('jwt'),
    invoiceFiles: files,
    notifications: notifications,
  );
  await tester.tap(find.byIcon(Icons.person_outline));
  await tester.pumpAndSettle();
  await tester.tap(find.text('My orders'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('RS-000001'));
  await tester.pumpAndSettle();
}

FakeApi _api({bool? available, FakeReply? invoice}) => storeApi(
  (route, _) => switch (route) {
    'GET /order/history' => FakeReply.ok({
      'Orders': [
        {'OrderId': 1, 'CustomOrderNumber': 'RS-000001', 'ItemCount': 1},
      ],
      'PageNumber': 1,
      'TotalPages': 1,
    }),
    'GET /order/1' => FakeReply.ok({
      ...orderJson(placed: true),
      'IsInvoiceAvailable': ?available,
    }),
    'GET /order/1/invoice' => invoice ?? FakeReply.bytes(_pdf),
    _ => null,
  },
);

Future<void> _download(WidgetTester tester) async {
  final button = find.text('Download invoice');
  await tester.scrollUntilVisible(
    button,
    200,
    scrollable: find.byType(Scrollable).last,
  );
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('offers no invoice unless the server says so', (tester) async {
    await _openOrder(tester, _api(), FakeInvoiceFiles(), FakeNotifications());

    expect(find.text('Download invoice', skipOffstage: false), findsNothing);
  });

  testWidgets(
    'saves the invoice, notifies, and opens it on a tap',
    (tester) async {
      final files = FakeInvoiceFiles();
      final notifications = FakeNotifications();
      await _openOrder(tester, _api(available: true), files, notifications);

      await _download(tester);

      expect(files.saved, {'invoice-RS-000001.pdf': _pdf});
      expect(notifications.shown, [
        (
          id: 1,
          title: 'Invoice RS-000001 downloaded',
          payload: 'invoice-RS-000001.pdf',
        ),
      ]);
      expect(files.opened, isEmpty);

      notifications.tap(notifications.shown.single.payload);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(files.opened, ['invoice-RS-000001.pdf', 'invoice-RS-000001.pdf']);
    },
  );

  testWidgets('says when no app can open the invoice', (tester) async {
    final files = FakeInvoiceFiles()..openResult = InvoiceOpenResult.noViewer;
    final notifications = FakeNotifications();
    await _openOrder(tester, _api(available: true), files, notifications);

    notifications.tap('invoice-RS-000001.pdf');
    await tester.pumpAndSettle();

    expect(
      find.text('No app on this phone can open PDF files'),
      findsOneWidget,
    );
  });

  testWidgets('shows why an invoice was refused and reloads the order', (
    tester,
  ) async {
    final files = FakeInvoiceFiles();
    final notifications = FakeNotifications();
    final api = _api(
      available: true,
      invoice: FakeReply.error(400, ['A cancelled order has no invoice']),
    );
    await _openOrder(tester, api, files, notifications);

    await _download(tester);

    expect(find.text('A cancelled order has no invoice'), findsOneWidget);
    expect(api.routes.where((r) => r == 'GET /order/1'), hasLength(2));
    expect(files.saved, isEmpty);
    expect(notifications.shown, isEmpty);
  });

  testWidgets('keeps no invoice after signing out', (tester) async {
    final files = FakeInvoiceFiles();
    final notifications = FakeNotifications();
    await _openOrder(tester, _api(available: true), files, notifications);
    await _download(tester);

    final context = tester.element(find.byType(Scaffold).last);
    await ProviderScope.containerOf(
      context,
    ).read(sessionProvider.notifier).signOut();
    await tester.pumpAndSettle();

    expect(files.saved, isEmpty);
    expect(notifications.cleared, isTrue);
  });

  test('keeps invoices in their own folder', () async {
    final root = await Directory.systemTemp.createTemp('invoices');
    addTearDown(() => root.delete(recursive: true));
    final opened = <String>[];
    final files = DeviceInvoiceFiles(
      root: () async => root,
      openFile: (path) async {
        opened.add(path);
        return OpenResult();
      },
    );
    final name = invoiceFileName('RS/../7');
    expect(name, 'invoice-RS____7.pdf');

    await files.save(name, _pdf);
    expect(await files.open(name), InvoiceOpenResult.opened);
    expect(opened, ['${root.path}/invoices/$name']);
    expect(await files.open('../$name'), InvoiceOpenResult.missing);

    await files.deleteAll();
    expect(await files.open(name), InvoiceOpenResult.missing);
  });
}
