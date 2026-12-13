import 'package:flutter_test/flutter_test.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';
import 'package:material_ui/material_ui.dart';

FakeApi _api({required bool allowed, String? avatar}) => storeApi((route, _) {
  return switch (route) {
    'GET /home/applandingsettings' => FakeReply.ok({
      'AllowCustomersToUploadAvatars': allowed,
      'AvatarMaximumSizeBytes': 20000,
    }),
    'GET /customer/info' => FakeReply.ok({
      'FullName': 'Jane Doe',
      'Email': 'jane@example.com',
      'AvatarUrl': avatar,
    }),
    'DELETE /customer/avatar' => FakeReply.ok({'AvatarUrl': null}),
    _ => null,
  };
});

Future<void> _openProfile(WidgetTester tester, FakeApi api) async {
  await pumpApp(tester, api, store: MemoryTokenStore('jwt'));
  await tester.tap(find.byIcon(Icons.person_outline));
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(ListTile, 'Profile'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('hides the upload control while the store does not allow it', (
    tester,
  ) async {
    await _openProfile(tester, _api(allowed: false));

    expect(find.text('Add photo'), findsNothing);
    expect(find.text('Remove photo'), findsNothing);
  });

  testWidgets('offers to add a photo when the store allows it', (tester) async {
    await _openProfile(tester, _api(allowed: true));

    expect(find.text('Add photo'), findsOneWidget);
  });

  testWidgets('can always remove an existing photo', (tester) async {
    final api = _api(allowed: false, avatar: 'https://example.com/a.jpg');
    await _openProfile(tester, api);

    await tester.tap(find.text('Remove photo'));
    await tester.pumpAndSettle();

    expect(api.routes, contains('DELETE /customer/avatar'));
  });
}
