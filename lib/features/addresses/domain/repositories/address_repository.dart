import '../entities/address.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class AddressRepository {
  Future<AddressBook> getAddressBook();

  /// The blank form, or the one for the saved address [id].
  Future<AddressForm> getForm([int? id]);

  /// Adds the address, or saves it when it has an id.
  Future<Address> save(Address address);

  /// Returns the rest of the address book.
  Future<AddressBook> delete(int id);

  Future<List<Region>> getAreas(int districtId);
}
