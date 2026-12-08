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
  Future<AddressForm> getForm([int? id]) async {
    final response = id == null
        ? await _api.get(Endpoints.addressForm, anonymous: true)
        : await _api.get(Endpoints.address(id));
    return AddressForm.fromJson(response.object);
  }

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
  Future<List<Region>> getAreas(int districtId) async {
    final response = await _api.get(
      Endpoints.areas,
      query: {'districtId': districtId},
      anonymous: true,
    );
    return Region.fromOptions(response.object['AvailableAreas']);
  }
}
