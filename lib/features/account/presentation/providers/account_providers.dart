import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../../auth/domain/entities/customer_form.dart';
import '../../account_injection.dart';
import '../../domain/entities/topic.dart';
import '../../../../core/l10n/language_provider.dart';

part 'account_providers.g.dart';

@riverpod
Future<CustomerForm> profile(Ref ref) {
  ref.watch(sessionProvider);
  return ref.watch(accountRepositoryProvider).getProfile();
}

@Riverpod(keepAlive: true)
Future<List<Topic>> topics(Ref ref) {
  ref.watch(selectedLanguageProvider);
  return ref.watch(accountRepositoryProvider).getTopics();
}

@riverpod
Future<Topic> topic(Ref ref, String seName) {
  ref.watch(selectedLanguageProvider);
  return ref.watch(accountRepositoryProvider).getTopic(seName);
}
