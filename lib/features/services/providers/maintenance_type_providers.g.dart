// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_type_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$maintenanceTypesHash() => r'7b8c8d0d617fd93722ba1cf80a6b25d4bb981368';

/// Stream de todos los tipos de mantenimiento activos.
/// Se actualiza automáticamente cuando la tabla cambia.
///
/// Copied from [maintenanceTypes].
@ProviderFor(maintenanceTypes)
final maintenanceTypesProvider =
    AutoDisposeStreamProvider<List<MaintenanceType>>.internal(
  maintenanceTypes,
  name: r'maintenanceTypesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$maintenanceTypesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MaintenanceTypesRef
    = AutoDisposeStreamProviderRef<List<MaintenanceType>>;
String _$intervalOverridesByVehicleHash() =>
    r'97b27c78cf068ef8cdb2a52cad998307464aef17';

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

/// Future con los overrides de intervalo para un vehículo dado.
///
/// Copied from [intervalOverridesByVehicle].
@ProviderFor(intervalOverridesByVehicle)
const intervalOverridesByVehicleProvider = IntervalOverridesByVehicleFamily();

/// Future con los overrides de intervalo para un vehículo dado.
///
/// Copied from [intervalOverridesByVehicle].
class IntervalOverridesByVehicleFamily
    extends Family<AsyncValue<List<IntervalOverride>>> {
  /// Future con los overrides de intervalo para un vehículo dado.
  ///
  /// Copied from [intervalOverridesByVehicle].
  const IntervalOverridesByVehicleFamily();

  /// Future con los overrides de intervalo para un vehículo dado.
  ///
  /// Copied from [intervalOverridesByVehicle].
  IntervalOverridesByVehicleProvider call(
    int vehicleId,
  ) {
    return IntervalOverridesByVehicleProvider(
      vehicleId,
    );
  }

  @override
  IntervalOverridesByVehicleProvider getProviderOverride(
    covariant IntervalOverridesByVehicleProvider provider,
  ) {
    return call(
      provider.vehicleId,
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
  String? get name => r'intervalOverridesByVehicleProvider';
}

/// Future con los overrides de intervalo para un vehículo dado.
///
/// Copied from [intervalOverridesByVehicle].
class IntervalOverridesByVehicleProvider
    extends AutoDisposeFutureProvider<List<IntervalOverride>> {
  /// Future con los overrides de intervalo para un vehículo dado.
  ///
  /// Copied from [intervalOverridesByVehicle].
  IntervalOverridesByVehicleProvider(
    int vehicleId,
  ) : this._internal(
          (ref) => intervalOverridesByVehicle(
            ref as IntervalOverridesByVehicleRef,
            vehicleId,
          ),
          from: intervalOverridesByVehicleProvider,
          name: r'intervalOverridesByVehicleProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$intervalOverridesByVehicleHash,
          dependencies: IntervalOverridesByVehicleFamily._dependencies,
          allTransitiveDependencies:
              IntervalOverridesByVehicleFamily._allTransitiveDependencies,
          vehicleId: vehicleId,
        );

  IntervalOverridesByVehicleProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.vehicleId,
  }) : super.internal();

  final int vehicleId;

  @override
  Override overrideWith(
    FutureOr<List<IntervalOverride>> Function(
            IntervalOverridesByVehicleRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: IntervalOverridesByVehicleProvider._internal(
        (ref) => create(ref as IntervalOverridesByVehicleRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        vehicleId: vehicleId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<IntervalOverride>> createElement() {
    return _IntervalOverridesByVehicleProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is IntervalOverridesByVehicleProvider &&
        other.vehicleId == vehicleId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, vehicleId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin IntervalOverridesByVehicleRef
    on AutoDisposeFutureProviderRef<List<IntervalOverride>> {
  /// The parameter `vehicleId` of this provider.
  int get vehicleId;
}

class _IntervalOverridesByVehicleProviderElement
    extends AutoDisposeFutureProviderElement<List<IntervalOverride>>
    with IntervalOverridesByVehicleRef {
  _IntervalOverridesByVehicleProviderElement(super.provider);

  @override
  int get vehicleId => (origin as IntervalOverridesByVehicleProvider).vehicleId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
