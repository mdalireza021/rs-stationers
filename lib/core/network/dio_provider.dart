import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/env.dart';
import 'auth_interceptor.dart';

part 'dio_provider.g.dart';

/// The signed-in user's token. Replace when authentication is built.
@Riverpod(keepAlive: true)
String? authToken(Ref ref) => null;

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.apiBaseUrl,
      connectTimeout: Env.connectTimeout,
      receiveTimeout: Env.receiveTimeout,
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.add(AuthInterceptor(() => ref.read(authTokenProvider)));
  if (kDebugMode) {
    // Headers and bodies stay out of the log: they carry tokens and passwords.
    dio.interceptors.add(
      LogInterceptor(
        requestHeader: false,
        responseHeader: false,
        logPrint: (line) => debugPrint('$line'),
      ),
    );
  }
  ref.onDispose(dio.close);
  return dio;
}
