// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(profile)
final profileProvider = ProfileProvider._();

final class ProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<CustomerForm>,
          CustomerForm,
          FutureOr<CustomerForm>
        >
    with $FutureModifier<CustomerForm>, $FutureProvider<CustomerForm> {
  ProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileHash();

  @$internal
  @override
  $FutureProviderElement<CustomerForm> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CustomerForm> create(Ref ref) {
    return profile(ref);
  }
}

String _$profileHash() => r'4581d65991ce6e79b2d8777f4fe320b6f00905c0';

@ProviderFor(topics)
final topicsProvider = TopicsProvider._();

final class TopicsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Topic>>,
          List<Topic>,
          FutureOr<List<Topic>>
        >
    with $FutureModifier<List<Topic>>, $FutureProvider<List<Topic>> {
  TopicsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'topicsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$topicsHash();

  @$internal
  @override
  $FutureProviderElement<List<Topic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Topic>> create(Ref ref) {
    return topics(ref);
  }
}

String _$topicsHash() => r'ee5270a09c84fd5c814b4e2a5b322ab25a8184d0';

@ProviderFor(topic)
final topicProvider = TopicFamily._();

final class TopicProvider
    extends $FunctionalProvider<AsyncValue<Topic>, Topic, FutureOr<Topic>>
    with $FutureModifier<Topic>, $FutureProvider<Topic> {
  TopicProvider._({
    required TopicFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'topicProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$topicHash();

  @override
  String toString() {
    return r'topicProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Topic> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Topic> create(Ref ref) {
    final argument = this.argument as String;
    return topic(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TopicProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$topicHash() => r'c5ff0b614ada994851946740eb1afd1b9e849ecf';

final class TopicFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Topic>, String> {
  TopicFamily._()
    : super(
        retry: null,
        name: r'topicProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TopicProvider call(String seName) =>
      TopicProvider._(argument: seName, from: this);

  @override
  String toString() => r'topicProvider';
}
