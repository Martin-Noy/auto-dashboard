// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$vehicleListHash() => r'692901469dd1e94f8127211a3e29d17ab3e5fa4f';

/// Stream de todos los vehículos — se actualiza automáticamente cuando
/// la DB cambia (via Drift watchAll).
///
/// Copied from [vehicleList].
@ProviderFor(vehicleList)
final vehicleListProvider = AutoDisposeStreamProvider<List<Vehicle>>.internal(
  vehicleList,
  name: r'vehicleListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$vehicleListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef VehicleListRef = AutoDisposeStreamProviderRef<List<Vehicle>>;
String _$vehicleByIdHash() => r'c36cbf029245680e10aab12c746be79d0e5d512f';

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

/// Future con un único vehículo por ID.
///
/// Copied from [vehicleById].
@ProviderFor(vehicleById)
const vehicleByIdProvider = VehicleByIdFamily();

/// Future con un único vehículo por ID.
///
/// Copied from [vehicleById].
class VehicleByIdFamily extends Family<AsyncValue<Vehicle?>> {
  /// Future con un único vehículo por ID.
  ///
  /// Copied from [vehicleById].
  const VehicleByIdFamily();

  /// Future con un único vehículo por ID.
  ///
  /// Copied from [vehicleById].
  VehicleByIdProvider call(
    int id,
  ) {
    return VehicleByIdProvider(
      id,
    );
  }

  @override
  VehicleByIdProvider getProviderOverride(
    covariant VehicleByIdProvider provider,
  ) {
    return call(
      provider.id,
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
  String? get name => r'vehicleByIdProvider';
}

/// Future con un único vehículo por ID.
///
/// Copied from [vehicleById].
class VehicleByIdProvider extends AutoDisposeFutureProvider<Vehicle?> {
  /// Future con un único vehículo por ID.
  ///
  /// Copied from [vehicleById].
  VehicleByIdProvider(
    int id,
  ) : this._internal(
          (ref) => vehicleById(
            ref as VehicleByIdRef,
            id,
          ),
          from: vehicleByIdProvider,
          name: r'vehicleByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$vehicleByIdHash,
          dependencies: VehicleByIdFamily._dependencies,
          allTransitiveDependencies:
              VehicleByIdFamily._allTransitiveDependencies,
          id: id,
        );

  VehicleByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    FutureOr<Vehicle?> Function(VehicleByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: VehicleByIdProvider._internal(
        (ref) => create(ref as VehicleByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Vehicle?> createElement() {
    return _VehicleByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is VehicleByIdProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin VehicleByIdRef on AutoDisposeFutureProviderRef<Vehicle?> {
  /// The parameter `id` of this provider.
  int get id;
}

class _VehicleByIdProviderElement
    extends AutoDisposeFutureProviderElement<Vehicle?> with VehicleByIdRef {
  _VehicleByIdProviderElement(super.provider);

  @override
  int get id => (origin as VehicleByIdProvider).id;
}

String _$vehicleMakesHash() => r'20f9555062411cd617c5854d42ecba74e5a5a841';

/// Marcas únicas ordenadas, derivadas del JSON de intervalos.
///
/// Copied from [vehicleMakes].
@ProviderFor(vehicleMakes)
final vehicleMakesProvider = AutoDisposeProvider<List<String>>.internal(
  vehicleMakes,
  name: r'vehicleMakesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$vehicleMakesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef VehicleMakesRef = AutoDisposeProviderRef<List<String>>;
String _$vehicleModelsHash() => r'ed29daeb98dea6cad16d35104f6aedf4a7f8c5b1';

/// Modelos para una marca dada, derivados del JSON de intervalos.
///
/// Copied from [vehicleModels].
@ProviderFor(vehicleModels)
const vehicleModelsProvider = VehicleModelsFamily();

/// Modelos para una marca dada, derivados del JSON de intervalos.
///
/// Copied from [vehicleModels].
class VehicleModelsFamily extends Family<List<String>> {
  /// Modelos para una marca dada, derivados del JSON de intervalos.
  ///
  /// Copied from [vehicleModels].
  const VehicleModelsFamily();

  /// Modelos para una marca dada, derivados del JSON de intervalos.
  ///
  /// Copied from [vehicleModels].
  VehicleModelsProvider call(
    String make,
  ) {
    return VehicleModelsProvider(
      make,
    );
  }

  @override
  VehicleModelsProvider getProviderOverride(
    covariant VehicleModelsProvider provider,
  ) {
    return call(
      provider.make,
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
  String? get name => r'vehicleModelsProvider';
}

/// Modelos para una marca dada, derivados del JSON de intervalos.
///
/// Copied from [vehicleModels].
class VehicleModelsProvider extends AutoDisposeProvider<List<String>> {
  /// Modelos para una marca dada, derivados del JSON de intervalos.
  ///
  /// Copied from [vehicleModels].
  VehicleModelsProvider(
    String make,
  ) : this._internal(
          (ref) => vehicleModels(
            ref as VehicleModelsRef,
            make,
          ),
          from: vehicleModelsProvider,
          name: r'vehicleModelsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$vehicleModelsHash,
          dependencies: VehicleModelsFamily._dependencies,
          allTransitiveDependencies:
              VehicleModelsFamily._allTransitiveDependencies,
          make: make,
        );

  VehicleModelsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.make,
  }) : super.internal();

  final String make;

  @override
  Override overrideWith(
    List<String> Function(VehicleModelsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: VehicleModelsProvider._internal(
        (ref) => create(ref as VehicleModelsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        make: make,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<List<String>> createElement() {
    return _VehicleModelsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is VehicleModelsProvider && other.make == make;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, make.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin VehicleModelsRef on AutoDisposeProviderRef<List<String>> {
  /// The parameter `make` of this provider.
  String get make;
}

class _VehicleModelsProviderElement
    extends AutoDisposeProviderElement<List<String>> with VehicleModelsRef {
  _VehicleModelsProviderElement(super.provider);

  @override
  String get make => (origin as VehicleModelsProvider).make;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
