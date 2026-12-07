// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(registerForm)
final registerFormProvider = RegisterFormProvider._();

final class RegisterFormProvider
    extends
        $FunctionalProvider<
          AsyncValue<CustomerForm>,
          CustomerForm,
          FutureOr<CustomerForm>
        >
    with $FutureModifier<CustomerForm>, $FutureProvider<CustomerForm> {
  RegisterFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerFormHash();

  @$internal
  @override
  $FutureProviderElement<CustomerForm> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CustomerForm> create(Ref ref) {
    return registerForm(ref);
  }
}

String _$registerFormHash() => r'56ead557ef77e3adfb20e88310e4da82b92c372c';
