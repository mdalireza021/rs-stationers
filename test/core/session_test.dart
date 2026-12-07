import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/session/device_id.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_api.dart';

void main() {
  test('a token left over from a deleted install is dropped', () async {
    SharedPreferences.setMockInitialValues({});
    final tokens = MemoryTokenStore('left over');

    final session = await restoreSession(
      await SharedPreferences.getInstance(),
      tokens,
    );

    expect(session.token, isNull);
    expect(tokens.token, isNull);
    expect(session.deviceId, isNotEmpty);
  });

  test('a later launch keeps the token and device id', () async {
    SharedPreferences.setMockInitialValues({'device_id': 'abc'});

    final session = await restoreSession(
      await SharedPreferences.getInstance(),
      MemoryTokenStore('jwt'),
    );

    expect(session, (deviceId: 'abc', token: 'jwt'));
  });
}
