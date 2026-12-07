import '../entities/address.dart';

/// Methods throw a `Failure` when they cannot complete.
abstract interface class AddressRepository {
  Future<AddressBook> getAddressBook();

  Future<Address> getAddress(int id);

  /// Adds the address, or saves it when it has an id.
  Future<Address> save(Address address);

  /// Returns the rest of the address book.
  Future<AddressBook> delete(int id);

  Future<List<Region>> getDistricts();

  Future<List<Region>> getCities(int districtId);
}
