import '../../../core/network/api_client.dart';
import '../../../core/network/endpoints.dart';
import '../domain/entities/address.dart';
import '../domain/repositories/address_repository.dart';

class AddressRepositoryImpl implements AddressRepository {
  const AddressRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<AddressBook> getAddressBook() async =>
      AddressBook.fromJson((await _api.get(Endpoints.addresses)).object);

  @override
  Future<Address> getAddress(int id) async =>
      Address.fromJson((await _api.get(Endpoints.address(id))).object);

  @override
  Future<Address> save(Address address) async {
    final id = address.id;
    final response = id == null
        ? await _api.post(Endpoints.addresses, data: address.toBody())
        : await _api.put(Endpoints.address(id), data: address.toBody());
    return Address.fromJson(response.object);
  }

  @override
  Future<AddressBook> delete(int id) async =>
      AddressBook.fromJson((await _api.delete(Endpoints.address(id))).object);

  @override
  Future<List<Region>> getDistricts() async {
    final response = await _api.get(Endpoints.districts, anonymous: true);
    return response.list.map(Region.fromJson).toList();
  }

  @override
  Future<List<Region>> getCities(int districtId) async {
    final response = await _api.get(
      Endpoints.cities(districtId),
      anonymous: true,
    );
    return response.list.map(Region.fromJson).toList();
  }
}
