import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/utils/date_format.dart';
import 'package:rs_stationers/features/orders/presentation/widgets/status_chip.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  test('shows server times in Dhaka and spaces status names', () {
    expect(
      formatDhakaDateTime(DateTime.utc(2025, 12, 31, 20, 5)),
      '1 Jan 2026, 2:05 AM',
    );
    expect(StatusChip.label('NotYetShipped'), 'Not yet shipped');
  });

  testWidgets('opens an order and cancels it after confirming', (tester) async {
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /order/history' => FakeReply.ok({
          'Orders': [
            {
              'OrderId': 1,
              'CustomOrderNumber': 'RS-000001',
              'ItemCount': 1,
              'OrderStatus': 'Pending',
            },
          ],
          'PageNumber': 1,
          'TotalPages': 1,
        }),
        'GET /order/1' => FakeReply.ok(orderJson(placed: true)),
        'POST /order/1/cancel' => FakeReply.ok({
          ...orderJson(placed: true),
          'OrderStatus': 'Cancelled',
          'IsCancellable': false,
        }),
        _ => null,
      },
    );
    await pumpApp(tester, api, store: MemoryTokenStore('jwt'));

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My orders'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('RS-000001'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Cancel order'));
    await tester.pumpAndSettle();
    expect(api.routes, isNot(contains('POST /order/1/cancel')));

    await tester.tap(find.widgetWithText(TextButton, 'Cancel order'));
    await tester.pumpAndSettle();

    expect(find.text('Cancelled'), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Cancel order'), findsNothing);
  });

  testWidgets('shows the new status, payment method and timeline', (
    tester,
  ) async {
    Map<String, dynamic> step(String name, {String? date, bool done = false}) =>
        {
          'Status': name.replaceAll(' ', ''),
          'StatusName': name,
          'Date': date,
          'IsCompleted': done,
        };
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /order/history' => FakeReply.ok({
          'Orders': [
            {
              'OrderId': 1,
              'CustomOrderNumber': 'RS-000001',
              'ItemCount': 1,
              'Status': 'OrderPlaced',
              'StatusName': 'Order Placed',
              'PaymentMethodName': 'Cash on delivery',
              'OrderStatus': 'Confirmed',
              'ShippingStatus': 'NotYetShipped',
            },
          ],
          'PageNumber': 1,
          'TotalPages': 1,
        }),
        'GET /order/1' => FakeReply.ok({
          ...orderJson(placed: true),
          'Status': 'OrderPlaced',
          'StatusName': 'Order Placed',
          'StatusHistory': [
            step('Order Placed', done: true),
            step('Confirmed'),
          ],
        }),
        'POST /order/1/cancel' => FakeReply.ok({
          ...orderJson(placed: true),
          'Status': 'Cancelled',
          'StatusName': 'Cancelled',
          'IsCancellable': false,
          'StatusHistory': [
            step('Order Placed', done: true),
            step('Cancelled', date: '2026-01-01T01:00:00.000Z', done: true),
          ],
        }),
        _ => null,
      },
    );
    await pumpApp(tester, api, store: MemoryTokenStore('jwt'));

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My orders'));
    await tester.pumpAndSettle();
    expect(find.text('Order Placed'), findsOneWidget);
    expect(find.text('Not yet shipped'), findsNothing);
    expect(find.textContaining('Cash on delivery'), findsOneWidget);

    await tester.tap(find.text('RS-000001'));
    await tester.pumpAndSettle();
    // The chip and the first step of the timeline.
    expect(find.text('Order Placed'), findsNWidgets(2));
    expect(find.text('Confirmed'), findsOneWidget);
    expect(find.text('Not yet shipped'), findsNothing);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Cancel order'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Cancel order'));
    await tester.pumpAndSettle();

    expect(find.text('Confirmed'), findsNothing);
    expect(find.byIcon(Icons.cancel), findsOneWidget);
    expect(find.text('1 Jan 2026, 7:00 AM'), findsOneWidget);
  });
}
