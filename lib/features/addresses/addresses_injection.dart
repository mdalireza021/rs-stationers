import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_provider.dart';
import 'data/address_repository_impl.dart';
import 'domain/repositories/address_repository.dart';

part 'addresses_injection.g.dart';

@riverpod
AddressRepository addressRepository(Ref ref) =>
    AddressRepositoryImpl(ref.watch(apiClientProvider));
