import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../domain/models/vehicle.dart';

part 'vehicle_mutation_provider.g.dart';

/// Notifier para mutaciones CRUD de vehículos.
/// Estado == void porque los reads son via stream (vehicleListProvider).
@riverpod
class VehicleMutation extends _$VehicleMutation {
  @override
  FutureOr<void> build() {}

  Future<void> addVehicle(Vehicle vehicle) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleDaoProvider).insert(vehicle);
    });
  }

  Future<void> updateVehicle(Vehicle vehicle) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleDaoProvider).updateVehicle(vehicle);
    });
  }

  Future<void> deleteVehicle(int id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleDaoProvider).deleteById(id);
    });
  }

  /// Actualiza el km del vehículo.
  /// Lanza [ArgumentError] si [newKm] es menor al km actual.
  Future<void> updateKm(int id, int newKm) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final dao = ref.read(vehicleDaoProvider);
      final vehicle = await dao.getById(id);
      if (vehicle == null) throw ArgumentError('Vehicle not found: $id');
      if (newKm < vehicle.currentKm) {
        throw ArgumentError(
          'El km nuevo ($newKm) no puede ser menor al km actual (${vehicle.currentKm})',
        );
      }
      await dao.updateVehicle(
        vehicle.copyWith(
          currentKm: newKm,
          lastKmUpdateAt: DateTime.now().toUtc(),
        ),
      );
    });
  }
}
