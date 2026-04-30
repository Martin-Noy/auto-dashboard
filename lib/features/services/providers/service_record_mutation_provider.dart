import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../domain/models/service_record.dart';
import '../../settings/providers/settings_providers.dart';
import 'maintenance_status_provider.dart';

part 'service_record_mutation_provider.g.dart';

/// Notifier para mutaciones CRUD de registros de service.
/// Estado == void porque los reads se hacen via stream (serviceRecordsByVehicleProvider).
@riverpod
class ServiceRecordMutation extends _$ServiceRecordMutation {
  @override
  FutureOr<void> build() {}

  Future<void> add(ServiceRecord record) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRecordDaoProvider).insert(record);
    });
    // Reschedule fuera del guard: best-effort, no afecta el estado de la mutación.
    await _rescheduleForVehicle(record.vehicleId);
  }

  Future<void> updateRecord(ServiceRecord record) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRecordDaoProvider).updateRecord(record);
    });
    // Reschedule fuera del guard: best-effort, no afecta el estado de la mutación.
    await _rescheduleForVehicle(record.vehicleId);
  }

  Future<void> delete(int id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRecordDaoProvider).deleteById(id);
      // No vehicleId available here without a lookup; reschedule skipped.
      // Boot recovery will re-sync on next app open.
    });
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
