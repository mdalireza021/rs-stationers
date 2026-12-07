import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/session/session.dart';
import '../../addresses_injection.dart';
import '../../domain/entities/address.dart';

part 'address_providers.g.dart';

@riverpod
class AddressBookController extends _$AddressBookController {
  @override
  Future<AddressBook> build() {
    ref.watch(sessionProvider);
    return ref.watch(addressRepositoryProvider).getAddressBook();
  }

  Future<Address> save(Address address) async {
    final saved = await ref.read(addressRepositoryProvider).save(address);
    if (ref.mounted) ref.invalidateSelf();
    return saved;
  }

  Future<void> delete(int id) async {
    final book = await ref.read(addressRepositoryProvider).delete(id);
    if (ref.mounted) state = AsyncData(book);
  }
}

@riverpod
Future<Address> addressById(Ref ref, int id) {
  ref.watch(sessionProvider);
  return ref.watch(addressRepositoryProvider).getAddress(id);
}

@Riverpod(keepAlive: true)
Future<List<Region>> districts(Ref ref) =>
    ref.watch(addressRepositoryProvider).getDistricts();

@riverpod
Future<List<Region>> cities(Ref ref, int districtId) =>
    ref.watch(addressRepositoryProvider).getCities(districtId);
