import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rs_stationers/app/router/routes.dart';
import 'package:rs_stationers/features/addresses/domain/entities/address.dart';
import 'package:rs_stationers/features/addresses/presentation/providers/address_providers.dart';
import 'package:rs_stationers/features/checkout/domain/entities/checkout_form.dart';
import 'package:rs_stationers/features/checkout/presentation/widgets/address_section.dart';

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

  testWidgets('keeps the address just added at checkout selected', (
    tester,
  ) async {
    final reload = Completer<void>();
    var reads = 0;
    final api = FakeApi(
      (route, _) => switch (route) {
        'GET /customer/addresses' =>
          reads++ == 0
              ? FakeReply.ok({
                  'Addresses': [addressJson()],
                })
              : FakeReply.ok({
                  'Addresses': [addressJson(), addressJson(id: 2)],
                }, wait: reload.future),
        _ => FakeReply.ok(addressJson(id: 2)),
      },
    );
    (CheckoutAddress, Address)? choice;
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) => AddressSection(
                value: choice,
                onChanged: (value) => setState(() => choice = value),
              ),
            ),
          ),
        ),
        // Saves and returns the address, as the real form page does.
        GoRoute(
          path: Routes.newAddress,
          builder: (context, _) => Consumer(
            builder: (_, ref, _) => TextButton(
              onPressed: () async {
                final saved = await ref
                    .read(addressBookControllerProvider.notifier)
                    .save(const Address(firstName: 'New'));
                if (context.mounted) context.pop(saved);
              },
              child: const Text('Save'),
            ),
          ),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: fakeOverrides(api, store: MemoryTokenStore('jwt')),
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
    expect(choice?.$2.id, 1);

    await tester.tap(find.text('Add new address'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    reload.complete();
    await tester.pumpAndSettle();

    expect(choice?.$2.id, 2);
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
