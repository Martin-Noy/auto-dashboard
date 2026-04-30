// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_mutation_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$vehicleMutationHash() => r'aa172bddec47dae5e2a8b269f665e933a2b59295';

/// Notifier para mutaciones CRUD de vehículos.
/// Estado == void porque los reads son via stream (vehicleListProvider).
///
/// Copied from [VehicleMutation].
@ProviderFor(VehicleMutation)
final vehicleMutationProvider =
    AutoDisposeAsyncNotifierProvider<VehicleMutation, void>.internal(
  VehicleMutation.new,
  name: r'vehicleMutationProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$vehicleMutationHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$VehicleMutation = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
