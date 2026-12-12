import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/core/error/failures.dart';
import 'package:rs_stationers/core/network/dio_provider.dart';
import 'package:rs_stationers/core/session/session.dart';

import '../support/fake_api.dart';

void main() {
  test('sends the store headers and wraps and unwraps Data', () async {
    final api = FakeApi((_, _) => FakeReply.ok({'Ok': true}, message: 'Done'));
    final container = fakeContainer(api, store: MemoryTokenStore('jwt'));
    addTearDown(container.dispose);

    final response = await container
        .read(apiClientProvider)
        .post('/thing', data: {'A': 1});

    final request = api.requests.single;
    expect(request.headers['deviceId'], 'test-device');
    expect(request.headers['Token'], 'jwt');
    expect(request.headers.containsKey('Authorization'), isFalse);
    expect(request.headers['User-Agent'], 'rsstationers.flutter/v1');
    expect(request.data, {
      'Data': {'A': 1},
    });
    expect(response.object, {'Ok': true});
    expect(response.message, 'Done');
  });

  test('anonymous requests carry no token and null query values', () async {
    final api = FakeApi((_, _) => FakeReply.ok(null));
    final container = fakeContainer(api, store: MemoryTokenStore('jwt'));
    addTearDown(container.dispose);

    await container
        .read(apiClientProvider)
        .get('/thing', query: {'A': 1, 'B': null}, anonymous: true);

    expect(api.requests.single.headers.containsKey('Token'), isFalse);
    expect(api.requests.single.queryParameters, {'A': 1});
  });

  test('a rejected token signs the shopper out', () async {
    final store = MemoryTokenStore('old');
    final api = FakeApi((_, _) => FakeReply.error(401, ['Expired']));
    final container = fakeContainer(api, store: store);
    addTearDown(container.dispose);

    await expectLater(
      container.read(apiClientProvider).get('/catalog/categories'),
      throwsA(isA<UnauthorizedFailure>()),
    );

    expect(container.read(sessionProvider), isNull);
    expect(store.token, isNull);
    expect(container.read(sessionExpiryProvider), 1);
  });

  test('a 401 without a token (wrong password) changes nothing', () async {
    final store = MemoryTokenStore('current');
    final api = FakeApi((_, _) => FakeReply.error(401, ['Wrong password']));
    final container = fakeContainer(api, store: store);
    addTearDown(container.dispose);

    await expectLater(
      container.read(apiClientProvider).post('/login', anonymous: true),
      throwsA(
        isA<UnauthorizedFailure>().having(
          (f) => f.message,
          'message',
          'Wrong password',
        ),
      ),
    );

    expect(store.token, 'current');
    expect(container.read(sessionExpiryProvider), 0);
  });

  final cases = <int, TypeMatcher<Failure>>{
    400: isA<ValidationFailure>(),
    403: isA<ForbiddenFailure>(),
    404: isA<NotFoundFailure>(),
    409: isA<ConflictFailure>(),
    422: isA<IdempotencyFailure>(),
    429: isA<RateLimitFailure>().having(
      (f) => f.retryAfter,
      'retryAfter',
      const Duration(seconds: 30),
    ),
    500: isA<ServerFailure>(),
    503: isA<UnavailableFailure>(),
  };

  cases.forEach((status, matcher) {
    test('maps $status to a Failure', () async {
      final api = FakeApi(
        (_, _) =>
            FakeReply.error(status, ['Nope'], headers: {'retry-after': '30'}),
      );
      final container = fakeContainer(api);
      addTearDown(container.dispose);

      await expectLater(
        container.read(apiClientProvider).get('/thing'),
        throwsA(matcher),
      );
    });
  });

  test('maps a 422 with an ErrorCode to DeliveryFailure', () async {
    final api = FakeApi(
      (_, _) => FakeReply.error(
        422,
        ['No shipping method'],
        message: 'Delivery is paused',
        code: 'SHIPPING_METHOD_INACTIVE',
      ),
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);

    await expectLater(
      container.read(apiClientProvider).get('/thing'),
      throwsA(
        isA<DeliveryFailure>()
            .having((f) => f.message, 'message', 'Delivery is paused')
            .having((f) => f.code, 'code', 'SHIPPING_METHOD_INACTIVE'),
      ),
    );
  });

  test('maps a lost connection to NetworkFailure', () async {
    final api = FakeApi(
      (_, request) => throw DioException.connectionError(
        requestOptions: request,
        reason: 'offline',
      ),
    );
    final container = fakeContainer(api);
    addTearDown(container.dispose);

    await expectLater(
      container.read(apiClientProvider).get('/thing'),
      throwsA(isA<NetworkFailure>()),
    );
  });
}
