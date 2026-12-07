import '../../../core/network/api_client.dart';
import '../domain/entities/address.dart';
import '../domain/repositories/address_repository.dart';

class AddressRepositoryImpl implements AddressRepository {
  const AddressRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<AddressBook> getAddressBook() async =>
      AddressBook.fromJson((await _api.get('/customer/addresses')).object);

  @override
  Future<Address> getAddress(int id) async =>
      Address.fromJson((await _api.get('/customer/addresses/$id')).object);

  @override
  Future<Address> save(Address address) async {
    final id = address.id;
    final response = id == null
        ? await _api.post('/customer/addresses', data: address.toBody())
        : await _api.put('/customer/addresses/$id', data: address.toBody());
    return Address.fromJson(response.object);
  }

  @override
  Future<AddressBook> delete(int id) async => AddressBook.fromJson(
    (await _api.delete('/customer/addresses/$id')).object,
  );

  @override
  Future<List<Region>> getDistricts() async {
    final response = await _api.get('/directory/districts', anonymous: true);
    return response.list.map(Region.fromJson).toList();
  }

  @override
  Future<List<Region>> getCities(int districtId) async {
    final response = await _api.get(
      '/directory/districts/$districtId/cities',
      anonymous: true,
    );
    return response.list.map(Region.fromJson).toList();
  }
}
