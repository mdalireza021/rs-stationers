import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/wishlist_repository_impl.dart';
import 'domain/repositories/wishlist_repository.dart';

part 'wishlist_injection.g.dart';

@riverpod
WishlistRepository wishlistRepository(Ref ref) =>
    WishlistRepositoryImpl(ref.watch(apiClientProvider));
