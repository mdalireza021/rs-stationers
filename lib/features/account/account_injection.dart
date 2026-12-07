import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import '../../core/session/session.dart';
import 'data/account_repository_impl.dart';
import 'domain/repositories/account_repository.dart';
import 'domain/usecases/change_password.dart';

part 'account_injection.g.dart';

@riverpod
AccountRepository accountRepository(Ref ref) =>
    AccountRepositoryImpl(ref.watch(apiClientProvider));

@Riverpod(keepAlive: true)
ChangePassword changePassword(Ref ref) => ChangePassword(
  ref.watch(accountRepositoryProvider),
  ref.watch(sessionProvider.notifier).signIn,
);
