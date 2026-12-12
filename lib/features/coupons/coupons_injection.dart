import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/coupons_repository_impl.dart';
import 'domain/repositories/coupons_repository.dart';

part 'coupons_injection.g.dart';

@riverpod
CouponsRepository couponsRepository(Ref ref) =>
    CouponsRepositoryImpl(ref.watch(apiClientProvider));
