// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddressBookController)
final addressBookControllerProvider = AddressBookControllerProvider._();

final class AddressBookControllerProvider
    extends $AsyncNotifierProvider<AddressBookController, AddressBook> {
  AddressBookControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addressBookControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addressBookControllerHash();

  @$internal
  @override
  AddressBookController create() => AddressBookController();
}

String _$addressBookControllerHash() =>
    r'8c33066622b6e11aea99913a2b17da2e1574d8d9';

abstract class _$AddressBookController extends $AsyncNotifier<AddressBook> {
  FutureOr<AddressBook> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AddressBook>, AddressBook>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AddressBook>, AddressBook>,
              AsyncValue<AddressBook>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(addressById)
final addressByIdProvider = AddressByIdFamily._();

final class AddressByIdProvider
    extends $FunctionalProvider<AsyncValue<Address>, Address, FutureOr<Address>>
    with $FutureModifier<Address>, $FutureProvider<Address> {
  AddressByIdProvider._({
    required AddressByIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'addressByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addressByIdHash();

  @override
  String toString() {
    return r'addressByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Address> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Address> create(Ref ref) {
    final argument = this.argument as int;
    return addressById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AddressByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addressByIdHash() => r'c74c90c4bc367337105b4641e66d8167dc005e36';

final class AddressByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Address>, int> {
  AddressByIdFamily._()
    : super(
        retry: null,
        name: r'addressByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AddressByIdProvider call(int id) =>
      AddressByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'addressByIdProvider';
}

@ProviderFor(districts)
final districtsProvider = DistrictsProvider._();

final class DistrictsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Region>>,
          List<Region>,
          FutureOr<List<Region>>
        >
    with $FutureModifier<List<Region>>, $FutureProvider<List<Region>> {
  DistrictsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'districtsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$districtsHash();

  @$internal
  @override
  $FutureProviderElement<List<Region>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Region>> create(Ref ref) {
    return districts(ref);
  }
}

String _$districtsHash() => r'ddfb0b96667c812aa1cdbfad4fd5359cd84414e4';

@ProviderFor(cities)
final citiesProvider = CitiesFamily._();

final class CitiesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Region>>,
          List<Region>,
          FutureOr<List<Region>>
        >
    with $FutureModifier<List<Region>>, $FutureProvider<List<Region>> {
  CitiesProvider._({
    required CitiesFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'citiesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$citiesHash();

  @override
  String toString() {
    return r'citiesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Region>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Region>> create(Ref ref) {
    final argument = this.argument as int;
    return cities(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CitiesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$citiesHash() => r'c98e6915bb97da0bd9e5a38e1741a1eeb5574cb8';

final class CitiesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Region>>, int> {
  CitiesFamily._()
    : super(
        retry: null,
        name: r'citiesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CitiesProvider call(int districtId) =>
      CitiesProvider._(argument: districtId, from: this);

  @override
  String toString() => r'citiesProvider';
}
