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
    // Return only once the list holds the address, so a caller can select it.
    if (ref.mounted) {
      ref.invalidateSelf();
      try {
        await future;
      } catch (_) {
        // The address is saved; the list shows its own error and a retry.
      }
    }
    return saved;
  }

  Future<void> delete(int id) async {
    final book = await ref.read(addressRepositoryProvider).delete(id);
    if (ref.mounted) state = AsyncData(book);
  }
}

/// Read afresh each time: the store can change the form's rules.
@riverpod
Future<AddressForm> addressForm(Ref ref, int? id) {
  ref.watch(sessionProvider);
  return ref.watch(addressRepositoryProvider).getForm(id);
}

@riverpod
Future<List<Region>> areas(Ref ref, int districtId) =>
    ref.watch(addressRepositoryProvider).getAreas(districtId);
