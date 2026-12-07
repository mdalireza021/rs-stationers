import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/catalog_repository_impl.dart';
import 'domain/repositories/catalog_repository.dart';

part 'catalog_injection.g.dart';

@riverpod
CatalogRepository catalogRepository(Ref ref) =>
    CatalogRepositoryImpl(ref.watch(apiClientProvider));
