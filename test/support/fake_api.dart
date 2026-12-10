import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:rs_stationers/core/network/dio_provider.dart';
import 'package:rs_stationers/core/session/session.dart';
import 'package:rs_stationers/core/session/token_store.dart';

class FakeReply {
  const FakeReply(
    this.body, {
    this.status = 200,
    this.headers = const {},
    this.wait,
  });

  /// A successful envelope around [data].
  FakeReply.ok(Object? data, {String message = '', Future<void>? wait})
    : this({
        'Data': data,
        'Message': message,
        'ErrorList': <String>[],
      }, wait: wait);

  FakeReply.error(
    int status,
    List<String> errors, {
    Object? data,
    Map<String, String> headers = const {},
    String message = '',
    String? code,
  }) : this(
         {
           'Data': data,
           'Message': message,
           'ErrorList': errors,
           'ErrorCode': ?code,
         },
         status: status,
         headers: headers,
       );

  /// A file, sent as it is.
  FakeReply.bytes(List<int> bytes) : this(Uint8List.fromList(bytes));

  final Object? body;
  final int status;
  final Map<String, String> headers;

  /// Holds the reply back until this completes, to simulate a slow server.
  final Future<void>? wait;
}

/// Stands in for the server: records requests and answers them with [handler].
class FakeApi implements HttpClientAdapter {
  FakeApi(this.handler);

  /// Receives `GET /shoppingcart` style keys. Throw a [DioException] to
  /// simulate a network problem.
  FakeReply Function(String route, RequestOptions request) handler;

  final requests = <RequestOptions>[];

  List<String> get routes => [for (final r in requests) _route(r)];

  static String _route(RequestOptions r) =>
      '${r.method} ${r.path.split('?').first}';

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final reply = handler(_route(options), options);
    await reply.wait;
    final body = reply.body;
    if (body is Uint8List) {
      return ResponseBody.fromBytes(
        body,
        reply.status,
        headers: {
          Headers.contentTypeHeader: ['application/pdf'],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode(body),
      reply.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        for (final entry in reply.headers.entries) entry.key: [entry.value],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class MemoryTokenStore implements TokenStore {
  MemoryTokenStore([this.token]);

  String? token;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> write(String value) async => token = value;

  @override
  Future<void> delete() async => token = null;
}

List<Override> fakeOverrides(FakeApi api, {MemoryTokenStore? store}) {
  final tokens = store ?? MemoryTokenStore();
  return [
    httpClientAdapterProvider.overrideWithValue(api),
    deviceIdProvider.overrideWithValue('test-device'),
    initialTokenProvider.overrideWithValue(tokens.token),
    tokenStoreProvider.overrideWithValue(tokens),
  ];
}

ProviderContainer fakeContainer(FakeApi api, {MemoryTokenStore? store}) =>
    ProviderContainer(
      retry: (_, _) => null,
      overrides: fakeOverrides(api, store: store),
    );
