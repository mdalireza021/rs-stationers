import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import '../../core/session/session.dart';
import 'data/auth_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/usecases/auth_usecases.dart';

part 'auth_injection.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) =>
    AuthRepositoryImpl(ref.watch(apiClientProvider));

// The use cases stay alive: a form may be gone before the request returns.

@Riverpod(keepAlive: true)
SignIn signIn(Ref ref) => SignIn(
  ref.watch(authRepositoryProvider),
  ref.watch(sessionProvider.notifier).signIn,
);

@Riverpod(keepAlive: true)
Register register(Ref ref) => Register(
  ref.watch(authRepositoryProvider),
  ref.watch(sessionProvider.notifier).signIn,
);

@Riverpod(keepAlive: true)
SignOut signOut(Ref ref) => SignOut(
  ref.watch(authRepositoryProvider),
  ref.watch(sessionProvider.notifier).signOut,
);
