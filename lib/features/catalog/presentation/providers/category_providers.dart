import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../catalog_injection.dart';
import '../../domain/entities/category.dart';

part 'category_providers.g.dart';

@Riverpod(keepAlive: true)
Future<List<Category>> categories(Ref ref) {
  ref.watch(sessionProvider);
  return ref.watch(catalogRepositoryProvider).getCategories();
}
