// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_detail_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$providerDetailStateHash() =>
    r'8482ac351b4203d8b2251a103f9b8f72fbe17700';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Provider for loading a provider's details by name.
///
/// Copied from [providerDetailState].
@ProviderFor(providerDetailState)
const providerDetailStateProvider = ProviderDetailStateFamily();

/// Provider for loading a provider's details by name.
///
/// Copied from [providerDetailState].
class ProviderDetailStateFamily extends Family<AsyncValue<ProviderDetail?>> {
  /// Provider for loading a provider's details by name.
  ///
  /// Copied from [providerDetailState].
  const ProviderDetailStateFamily();

  /// Provider for loading a provider's details by name.
  ///
  /// Copied from [providerDetailState].
  ProviderDetailStateProvider call(
    String providerName,
  ) {
    return ProviderDetailStateProvider(
      providerName,
    );
  }

  @override
  ProviderDetailStateProvider getProviderOverride(
    covariant ProviderDetailStateProvider provider,
  ) {
    return call(
      provider.providerName,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'providerDetailStateProvider';
}

/// Provider for loading a provider's details by name.
///
/// Copied from [providerDetailState].
class ProviderDetailStateProvider
    extends AutoDisposeFutureProvider<ProviderDetail?> {
  /// Provider for loading a provider's details by name.
  ///
  /// Copied from [providerDetailState].
  ProviderDetailStateProvider(
    String providerName,
  ) : this._internal(
          (ref) => providerDetailState(
            ref as ProviderDetailStateRef,
            providerName,
          ),
          from: providerDetailStateProvider,
          name: r'providerDetailStateProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$providerDetailStateHash,
          dependencies: ProviderDetailStateFamily._dependencies,
          allTransitiveDependencies:
              ProviderDetailStateFamily._allTransitiveDependencies,
          providerName: providerName,
        );

  ProviderDetailStateProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.providerName,
  }) : super.internal();

  final String providerName;

  @override
  Override overrideWith(
    FutureOr<ProviderDetail?> Function(ProviderDetailStateRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ProviderDetailStateProvider._internal(
        (ref) => create(ref as ProviderDetailStateRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        providerName: providerName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ProviderDetail?> createElement() {
    return _ProviderDetailStateProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProviderDetailStateProvider &&
        other.providerName == providerName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, providerName.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ProviderDetailStateRef on AutoDisposeFutureProviderRef<ProviderDetail?> {
  /// The parameter `providerName` of this provider.
  String get providerName;
}

class _ProviderDetailStateProviderElement
    extends AutoDisposeFutureProviderElement<ProviderDetail?>
    with ProviderDetailStateRef {
  _ProviderDetailStateProviderElement(super.provider);

  @override
  String get providerName =>
      (origin as ProviderDetailStateProvider).providerName;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
