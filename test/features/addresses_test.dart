import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/addresses/domain/entities/address.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';
import '../support/pump_app.dart';

void main() {
  test('sends only the writable address properties', () {
    final body = Address.fromJson(addressJson()).toBody();

    expect(body.keys, [
      'FirstName',
      'LastName',
      'Email',
      'Phone',
      'DistrictId',
      'CityId',
      'Area',
      'StreetAddress',
      'ZipPostalCode',
    ]);
  });

  testWidgets('lists addresses and requires fields on a new one', (
    tester,
  ) async {
    final api = storeApi(
      (route, _) => switch (route) {
        'GET /customer/addresses' => FakeReply.ok({
          'Addresses': [addressJson()],
          'MaxAddresses': 10,
        }),
        'GET /directory/districts' => FakeReply.ok([
          {'Id': 14, 'Name': 'Dhaka'},
        ]),
        _ => null,
      },
    );
    await pumpApp(tester, api, store: MemoryTokenStore('jwt'));

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Addresses'));
    await tester.pumpAndSettle();
    expect(find.text('Jane Doe'), findsOneWidget);

    await tester.tap(find.text('Add address'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Save address'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save address'));
    await tester.pumpAndSettle();

    expect(find.text('District is required'), findsOneWidget);
    expect(api.routes, isNot(contains('POST /customer/addresses')));
  });
}
