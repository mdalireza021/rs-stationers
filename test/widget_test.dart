import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/app/app.dart';

import 'support/fake_api.dart';

void main() {
  testWidgets('shows the five tabs', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: fakeOverrides(FakeApi((_, _) => FakeReply.ok(null))),
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    for (final tab in ['Home', 'Categories', 'Cart', 'Wishlist', 'Account']) {
      expect(find.widgetWithText(NavigationBar, tab), findsOneWidget);
    }
  });
}
