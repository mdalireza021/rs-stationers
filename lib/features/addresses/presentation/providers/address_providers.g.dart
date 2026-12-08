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
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AddressBook>, AddressBook>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AddressBook>, AddressBook>,
              AsyncValue<AddressBook>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Read afresh each time: the store can change the form's rules.

@ProviderFor(addressForm)
final addressFormProvider = AddressFormFamily._();

/// Read afresh each time: the store can change the form's rules.

final class AddressFormProvider
    extends
        $FunctionalProvider<
          AsyncValue<AddressForm>,
          AddressForm,
          FutureOr<AddressForm>
        >
    with $FutureModifier<AddressForm>, $FutureProvider<AddressForm> {
  /// Read afresh each time: the store can change the form's rules.
  AddressFormProvider._({
    required AddressFormFamily super.from,
    required int? super.argument,
  }) : super(
         retry: null,
         name: r'addressFormProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addressFormHash();

  @override
  String toString() {
    return r'addressFormProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AddressForm> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AddressForm> create(Ref ref) {
    final argument = this.argument as int?;
    return addressForm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AddressFormProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addressFormHash() => r'830dc79ed9a01442240b596799fb2755b906788d';

/// Read afresh each time: the store can change the form's rules.

final class AddressFormFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AddressForm>, int?> {
  AddressFormFamily._()
    : super(
        retry: null,
        name: r'addressFormProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Read afresh each time: the store can change the form's rules.

  AddressFormProvider call(int? id) =>
      AddressFormProvider._(argument: id, from: this);

  @override
  String toString() => r'addressFormProvider';
}

@ProviderFor(areas)
final areasProvider = AreasFamily._();

final class AreasProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Region>>,
          List<Region>,
          FutureOr<List<Region>>
        >
    with $FutureModifier<List<Region>>, $FutureProvider<List<Region>> {
  AreasProvider._({
    required AreasFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'areasProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$areasHash();

  @override
  String toString() {
    return r'areasProvider'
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
    return areas(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AreasProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$areasHash() => r'0ac0c9bf647ab787947adcf8e312199cefc8f2aa';

final class AreasFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Region>>, int> {
  AreasFamily._()
    : super(
        retry: null,
        name: r'areasProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AreasProvider call(int districtId) =>
      AreasProvider._(argument: districtId, from: this);

  @override
  String toString() => r'areasProvider';
}
