import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../catalog_injection.dart';
import '../../domain/entities/category.dart';
import '../../../../core/l10n/language_provider.dart';

part 'category_providers.g.dart';

@Riverpod(keepAlive: true)
Future<List<Category>> categories(Ref ref) {
  ref.watch(sessionProvider);
  // The server translates this text.
  ref.watch(selectedLanguageProvider);
  return ref.watch(catalogRepositoryProvider).getCategories();
}
