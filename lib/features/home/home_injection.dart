import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/home_repository_impl.dart';
import 'domain/repositories/home_repository.dart';

part 'home_injection.g.dart';

@riverpod
HomeRepository homeRepository(Ref ref) =>
    HomeRepositoryImpl(ref.watch(apiClientProvider));
