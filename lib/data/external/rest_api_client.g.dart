// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rest_api_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$restApiClientHash() => r'72afd8e6b7fa13bda4a6c924f7faf5817dd97129';

/// See also [restApiClient].
@ProviderFor(restApiClient)
final restApiClientProvider = AutoDisposeProvider<RestApiClient>.internal(
  restApiClient,
  name: r'restApiClientProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$restApiClientHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef RestApiClientRef = AutoDisposeProviderRef<RestApiClient>;
String _$userSessionExpiredStateHash() =>
    r'f8348b396a01e29eaf08b2142fc82748540ccaed';

/// See also [UserSessionExpiredState].
@ProviderFor(UserSessionExpiredState)
final userSessionExpiredStateProvider =
    AutoDisposeNotifierProvider<UserSessionExpiredState, ApiError?>.internal(
  UserSessionExpiredState.new,
  name: r'userSessionExpiredStateProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userSessionExpiredStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$UserSessionExpiredState = AutoDisposeNotifier<ApiError?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
