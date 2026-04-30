// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_status_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$maintenanceStatusHash() => r'3eae0fd27137359b700fc9ae265ba874e96f8965';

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

/// Calcula el estado de mantenimiento para un vehículo combinando:
/// - Datos del vehículo (vehicleByIdProvider)
/// - Registros de service (serviceRecordsByVehicleProvider — stream)
/// - Tipos de mantenimiento (maintenanceTypesProvider — stream)
/// - Overrides de intervalo (intervalOverridesByVehicleProvider)
/// - Datos del JSON de intervalos (intervalDataProvider)
///
/// Se recalcula automáticamente cuando cualquiera de sus fuentes cambia.
///
/// Copied from [maintenanceStatus].
@ProviderFor(maintenanceStatus)
const maintenanceStatusProvider = MaintenanceStatusFamily();

/// Calcula el estado de mantenimiento para un vehículo combinando:
/// - Datos del vehículo (vehicleByIdProvider)
/// - Registros de service (serviceRecordsByVehicleProvider — stream)
/// - Tipos de mantenimiento (maintenanceTypesProvider — stream)
/// - Overrides de intervalo (intervalOverridesByVehicleProvider)
/// - Datos del JSON de intervalos (intervalDataProvider)
///
/// Se recalcula automáticamente cuando cualquiera de sus fuentes cambia.
///
/// Copied from [maintenanceStatus].
class MaintenanceStatusFamily
    extends Family<AsyncValue<List<MaintenanceStatus>>> {
  /// Calcula el estado de mantenimiento para un vehículo combinando:
  /// - Datos del vehículo (vehicleByIdProvider)
  /// - Registros de service (serviceRecordsByVehicleProvider — stream)
  /// - Tipos de mantenimiento (maintenanceTypesProvider — stream)
  /// - Overrides de intervalo (intervalOverridesByVehicleProvider)
  /// - Datos del JSON de intervalos (intervalDataProvider)
  ///
  /// Se recalcula automáticamente cuando cualquiera de sus fuentes cambia.
  ///
  /// Copied from [maintenanceStatus].
  const MaintenanceStatusFamily();

  /// Calcula el estado de mantenimiento para un vehículo combinando:
  /// - Datos del vehículo (vehicleByIdProvider)
  /// - Registros de service (serviceRecordsByVehicleProvider — stream)
  /// - Tipos de mantenimiento (maintenanceTypesProvider — stream)
  /// - Overrides de intervalo (intervalOverridesByVehicleProvider)
  /// - Datos del JSON de intervalos (intervalDataProvider)
  ///
  /// Se recalcula automáticamente cuando cualquiera de sus fuentes cambia.
  ///
  /// Copied from [maintenanceStatus].
  MaintenanceStatusProvider call(
    int vehicleId,
  ) {
    return MaintenanceStatusProvider(
      vehicleId,
    );
  }

  @override
  MaintenanceStatusProvider getProviderOverride(
    covariant MaintenanceStatusProvider provider,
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
  String? get name => r'maintenanceStatusProvider';
}

/// Calcula el estado de mantenimiento para un vehículo combinando:
/// - Datos del vehículo (vehicleByIdProvider)
/// - Registros de service (serviceRecordsByVehicleProvider — stream)
/// - Tipos de mantenimiento (maintenanceTypesProvider — stream)
/// - Overrides de intervalo (intervalOverridesByVehicleProvider)
/// - Datos del JSON de intervalos (intervalDataProvider)
///
/// Se recalcula automáticamente cuando cualquiera de sus fuentes cambia.
///
/// Copied from [maintenanceStatus].
class MaintenanceStatusProvider
    extends AutoDisposeFutureProvider<List<MaintenanceStatus>> {
  /// Calcula el estado de mantenimiento para un vehículo combinando:
  /// - Datos del vehículo (vehicleByIdProvider)
  /// - Registros de service (serviceRecordsByVehicleProvider — stream)
  /// - Tipos de mantenimiento (maintenanceTypesProvider — stream)
  /// - Overrides de intervalo (intervalOverridesByVehicleProvider)
  /// - Datos del JSON de intervalos (intervalDataProvider)
  ///
  /// Se recalcula automáticamente cuando cualquiera de sus fuentes cambia.
  ///
  /// Copied from [maintenanceStatus].
  MaintenanceStatusProvider(
    int vehicleId,
  ) : this._internal(
          (ref) => maintenanceStatus(
            ref as MaintenanceStatusRef,
            vehicleId,
          ),
          from: maintenanceStatusProvider,
          name: r'maintenanceStatusProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$maintenanceStatusHash,
          dependencies: MaintenanceStatusFamily._dependencies,
          allTransitiveDependencies:
              MaintenanceStatusFamily._allTransitiveDependencies,
          vehicleId: vehicleId,
        );

  MaintenanceStatusProvider._internal(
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
    FutureOr<List<MaintenanceStatus>> Function(MaintenanceStatusRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MaintenanceStatusProvider._internal(
        (ref) => create(ref as MaintenanceStatusRef),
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
  AutoDisposeFutureProviderElement<List<MaintenanceStatus>> createElement() {
    return _MaintenanceStatusProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MaintenanceStatusProvider && other.vehicleId == vehicleId;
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
mixin MaintenanceStatusRef
    on AutoDisposeFutureProviderRef<List<MaintenanceStatus>> {
  /// The parameter `vehicleId` of this provider.
  int get vehicleId;
}

class _MaintenanceStatusProviderElement
    extends AutoDisposeFutureProviderElement<List<MaintenanceStatus>>
    with MaintenanceStatusRef {
  _MaintenanceStatusProviderElement(super.provider);

  @override
  int get vehicleId => (origin as MaintenanceStatusProvider).vehicleId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
