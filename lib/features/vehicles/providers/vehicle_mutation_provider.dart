import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../domain/models/vehicle.dart';
import '../../services/providers/maintenance_status_provider.dart';
import '../../settings/providers/settings_providers.dart';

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
      // Cancelar notificaciones: best-effort, no propaga error.
      try {
        await ref.read(reminderSchedulerProvider).cancelForVehicle(id);
      } catch (_) {
        // Ignorar si el provider no está disponible (ej: tests sin override).
      }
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
    // Re-agendar notificaciones fuera del guard: best-effort, no afecta el estado.
    await _rescheduleForVehicle(id);
  }

  /// Re-agenda las notificaciones para el vehículo después de un cambio.
  /// Es best-effort: cualquier error se silencia para no afectar el flujo principal.
  Future<void> _rescheduleForVehicle(int vehicleId) async {
    try {
      // Verificar que el NotificationService esté inicializado antes de continuar.
      ref.read(notificationServiceProvider);
    } catch (_) {
      // NotificationService no está disponible (ej: tests sin override).
      return;
    }
    try {
      final statuses =
          await ref.read(maintenanceStatusProvider(vehicleId).future);
      final settings = await ref.read(appSettingsProvider.future);
      if (settings == null) return;
      await ref
          .read(reminderSchedulerProvider)
          .scheduleForVehicle(vehicleId, statuses, settings);
    } catch (_) {
      // Reschedule es best-effort; no propaga error al usuario.
    }
  }
}
