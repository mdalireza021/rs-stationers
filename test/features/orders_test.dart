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
}
