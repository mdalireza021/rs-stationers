import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/env.dart';
import '../l10n/language_provider.dart';
import '../session/session.dart';
import 'api_client.dart';
import 'api_interceptor.dart';

part 'dio_provider.g.dart';

/// Replaced in tests with a fake server.
@Riverpod(keepAlive: true)
HttpClientAdapter? httpClientAdapter(Ref ref) => null;

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.apiBaseUrl,
      connectTimeout: Env.connectTimeout,
      receiveTimeout: Env.receiveTimeout,
      contentType: Headers.jsonContentType,
      listFormat: ListFormat.multi,
      headers: {'Accept': 'application/json'},
    ),
  );
  final adapter = ref.watch(httpClientAdapterProvider);
  if (adapter != null) dio.httpClientAdapter = adapter;

  dio.interceptors.add(
    ApiInterceptor(
      deviceId: ref.watch(deviceIdProvider),
      userAgent: Env.userAgent,
      readToken: () => ref.read(sessionProvider),
      onTokenRejected: () => ref.read(sessionProvider.notifier).expire(),
      // Read at send time, so the client is not rebuilt when it changes.
      readLanguage: () => ref.read(selectedLanguageProvider),
    ),
  );
  if (kDebugMode && adapter == null) {
    // Headers and bodies stay out of the log: they carry tokens and passwords.
    dio.interceptors.add(
      LogInterceptor(
        requestHeader: false,
        responseHeader: false,
        responseBody: false,
        logPrint: (line) => debugPrint('$line'),
      ),
    );
  }
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient(ref.watch(dioProvider));
