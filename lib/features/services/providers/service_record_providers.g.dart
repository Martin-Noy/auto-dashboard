// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_record_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$serviceRecordsByVehicleHash() =>
    r'4eacf2dbc3d71b107fde91704f7dcadd6d7a5515';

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

/// Stream de registros de service para un vehículo — ordenados más-reciente-primero.
/// Se actualiza automáticamente cuando la DB cambia (via Drift watchByVehicleId).
///
/// Copied from [serviceRecordsByVehicle].
@ProviderFor(serviceRecordsByVehicle)
const serviceRecordsByVehicleProvider = ServiceRecordsByVehicleFamily();

/// Stream de registros de service para un vehículo — ordenados más-reciente-primero.
/// Se actualiza automáticamente cuando la DB cambia (via Drift watchByVehicleId).
///
/// Copied from [serviceRecordsByVehicle].
class ServiceRecordsByVehicleFamily
    extends Family<AsyncValue<List<ServiceRecord>>> {
  /// Stream de registros de service para un vehículo — ordenados más-reciente-primero.
  /// Se actualiza automáticamente cuando la DB cambia (via Drift watchByVehicleId).
  ///
  /// Copied from [serviceRecordsByVehicle].
  const ServiceRecordsByVehicleFamily();

  /// Stream de registros de service para un vehículo — ordenados más-reciente-primero.
  /// Se actualiza automáticamente cuando la DB cambia (via Drift watchByVehicleId).
  ///
  /// Copied from [serviceRecordsByVehicle].
  ServiceRecordsByVehicleProvider call(
    int vehicleId,
  ) {
    return ServiceRecordsByVehicleProvider(
      vehicleId,
    );
  }

  @override
  ServiceRecordsByVehicleProvider getProviderOverride(
    covariant ServiceRecordsByVehicleProvider provider,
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
  String? get name => r'serviceRecordsByVehicleProvider';
}

/// Stream de registros de service para un vehículo — ordenados más-reciente-primero.
/// Se actualiza automáticamente cuando la DB cambia (via Drift watchByVehicleId).
///
/// Copied from [serviceRecordsByVehicle].
class ServiceRecordsByVehicleProvider
    extends AutoDisposeStreamProvider<List<ServiceRecord>> {
  /// Stream de registros de service para un vehículo — ordenados más-reciente-primero.
  /// Se actualiza automáticamente cuando la DB cambia (via Drift watchByVehicleId).
  ///
  /// Copied from [serviceRecordsByVehicle].
  ServiceRecordsByVehicleProvider(
    int vehicleId,
  ) : this._internal(
          (ref) => serviceRecordsByVehicle(
            ref as ServiceRecordsByVehicleRef,
            vehicleId,
          ),
          from: serviceRecordsByVehicleProvider,
          name: r'serviceRecordsByVehicleProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$serviceRecordsByVehicleHash,
          dependencies: ServiceRecordsByVehicleFamily._dependencies,
          allTransitiveDependencies:
              ServiceRecordsByVehicleFamily._allTransitiveDependencies,
          vehicleId: vehicleId,
        );

  ServiceRecordsByVehicleProvider._internal(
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
    Stream<List<ServiceRecord>> Function(ServiceRecordsByVehicleRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ServiceRecordsByVehicleProvider._internal(
        (ref) => create(ref as ServiceRecordsByVehicleRef),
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
  AutoDisposeStreamProviderElement<List<ServiceRecord>> createElement() {
    return _ServiceRecordsByVehicleProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ServiceRecordsByVehicleProvider &&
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
mixin ServiceRecordsByVehicleRef
    on AutoDisposeStreamProviderRef<List<ServiceRecord>> {
  /// The parameter `vehicleId` of this provider.
  int get vehicleId;
}

class _ServiceRecordsByVehicleProviderElement
    extends AutoDisposeStreamProviderElement<List<ServiceRecord>>
    with ServiceRecordsByVehicleRef {
  _ServiceRecordsByVehicleProviderElement(super.provider);

  @override
  int get vehicleId => (origin as ServiceRecordsByVehicleProvider).vehicleId;
}

String _$serviceRecordByIdHash() => r'7e827fd2a477d439d4fbc2e34bb298beba092c15';

/// Deriva un registro individual del stream de registros.
/// Retorna null si el registro no se encuentra (fue eliminado).
///
/// Copied from [serviceRecordById].
@ProviderFor(serviceRecordById)
const serviceRecordByIdProvider = ServiceRecordByIdFamily();

/// Deriva un registro individual del stream de registros.
/// Retorna null si el registro no se encuentra (fue eliminado).
///
/// Copied from [serviceRecordById].
class ServiceRecordByIdFamily extends Family<AsyncValue<ServiceRecord?>> {
  /// Deriva un registro individual del stream de registros.
  /// Retorna null si el registro no se encuentra (fue eliminado).
  ///
  /// Copied from [serviceRecordById].
  const ServiceRecordByIdFamily();

  /// Deriva un registro individual del stream de registros.
  /// Retorna null si el registro no se encuentra (fue eliminado).
  ///
  /// Copied from [serviceRecordById].
  ServiceRecordByIdProvider call(
    int vehicleId,
    int recordId,
  ) {
    return ServiceRecordByIdProvider(
      vehicleId,
      recordId,
    );
  }

  @override
  ServiceRecordByIdProvider getProviderOverride(
    covariant ServiceRecordByIdProvider provider,
  ) {
    return call(
      provider.vehicleId,
      provider.recordId,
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
  String? get name => r'serviceRecordByIdProvider';
}

/// Deriva un registro individual del stream de registros.
/// Retorna null si el registro no se encuentra (fue eliminado).
///
/// Copied from [serviceRecordById].
class ServiceRecordByIdProvider
    extends AutoDisposeFutureProvider<ServiceRecord?> {
  /// Deriva un registro individual del stream de registros.
  /// Retorna null si el registro no se encuentra (fue eliminado).
  ///
  /// Copied from [serviceRecordById].
  ServiceRecordByIdProvider(
    int vehicleId,
    int recordId,
  ) : this._internal(
          (ref) => serviceRecordById(
            ref as ServiceRecordByIdRef,
            vehicleId,
            recordId,
          ),
          from: serviceRecordByIdProvider,
          name: r'serviceRecordByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$serviceRecordByIdHash,
          dependencies: ServiceRecordByIdFamily._dependencies,
          allTransitiveDependencies:
              ServiceRecordByIdFamily._allTransitiveDependencies,
          vehicleId: vehicleId,
          recordId: recordId,
        );

  ServiceRecordByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.vehicleId,
    required this.recordId,
  }) : super.internal();

  final int vehicleId;
  final int recordId;

  @override
  Override overrideWith(
    FutureOr<ServiceRecord?> Function(ServiceRecordByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ServiceRecordByIdProvider._internal(
        (ref) => create(ref as ServiceRecordByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        vehicleId: vehicleId,
        recordId: recordId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ServiceRecord?> createElement() {
    return _ServiceRecordByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ServiceRecordByIdProvider &&
        other.vehicleId == vehicleId &&
        other.recordId == recordId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, vehicleId.hashCode);
    hash = _SystemHash.combine(hash, recordId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ServiceRecordByIdRef on AutoDisposeFutureProviderRef<ServiceRecord?> {
  /// The parameter `vehicleId` of this provider.
  int get vehicleId;

  /// The parameter `recordId` of this provider.
  int get recordId;
}

class _ServiceRecordByIdProviderElement
    extends AutoDisposeFutureProviderElement<ServiceRecord?>
    with ServiceRecordByIdRef {
  _ServiceRecordByIdProviderElement(super.provider);

  @override
  int get vehicleId => (origin as ServiceRecordByIdProvider).vehicleId;
  @override
  int get recordId => (origin as ServiceRecordByIdProvider).recordId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
