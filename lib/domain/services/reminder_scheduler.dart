import 'package:auto_dashboard/data/db/daos/reminder_dao.dart';
import 'package:auto_dashboard/domain/models/app_settings.dart';
import 'package:auto_dashboard/domain/models/maintenance_status.dart';
import 'package:auto_dashboard/domain/models/reminder.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/domain/services/notification_service.dart';

/// Interfaz mínima del servicio de notificaciones para facilitar testing.
abstract interface class NotificationScheduler {
  static int notificationId(int vehicleId, String typeCode) =>
      '$vehicleId:$typeCode'.hashCode & 0x7FFFFFFF;

  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  });

  Future<void> cancel(int id);
  Future<void> cancelAll();
}

/// Servicio de dominio puro que convierte [MaintenanceStatus] en [Reminder]
/// y delega el scheduling al sistema operativo a través de [NotificationService].
///
/// Stateless: sin estado propio, toda la persistencia pasa por [ReminderDao].
class ReminderScheduler {
  ReminderScheduler({
    required dynamic notifications,
    required ReminderDao reminderDao,
  })  : _notifications = notifications,
        _dao = reminderDao;

  final dynamic _notifications;
  final ReminderDao _dao;

  // ----------------------------------------------------------------
  // Public API
  // ----------------------------------------------------------------

  /// Calcula y agenda recordatorios para todos los [statuses] de un vehículo.
  ///
  /// Si [settings.notificationsEnabled] es false, no se agenda ninguna
  /// notificación pero sí se persiste el Reminder con isDismissed=true.
  ///
  /// [vehicle] es necesario para el fallback de createdAt en ítems nunca
  /// atendidos. Si es null y hay ítems neverServiced, se omite la fecha.
  Future<void> scheduleForVehicle(
    int vehicleId,
    List<MaintenanceStatus> statuses,
    AppSettings settings, {
    Vehicle? vehicle,
  }) async {
    for (final status in statuses) {
      final remindAt = _computeRemindAt(status, settings, vehicle);

      final notifId = NotificationService.notificationId(
        vehicleId,
        status.type.code,
      );

      final futureRemindAt = remindAt != null &&
              remindAt.isAfter(DateTime.now()) &&
              !status.isOverdue
          ? remindAt
          : null;

      final reminder = Reminder(
        id: 0, // será asignado por upsert
        vehicleId: vehicleId,
        maintenanceTypeId: status.type.id,
        remindAtDate: remindAt,
        isDismissed: futureRemindAt == null,
        notificationId: notifId,
      );

      await _dao.upsertByVehicleAndType(reminder);

      if (futureRemindAt != null && settings.notificationsEnabled) {
        await _notifications.schedule(
          id: notifId,
          title: 'Recordatorio: ${status.type.nameEs}',
          body: 'Tu vehículo necesita mantenimiento próximamente.',
          scheduledDate: futureRemindAt,
          payload: '{"vehicleId": "$vehicleId"}',
        );
      } else if (futureRemindAt == null) {
        // Cancelar notificación OS si el ítem está vencido/inactivo
        await _notifications.cancel(notifId);
      }
    }
  }

  /// Cancela todas las notificaciones y elimina los Reminders del vehículo.
  Future<void> cancelForVehicle(int vehicleId) async {
    final reminders = await _dao.getByVehicleId(vehicleId);
    for (final r in reminders) {
      if (r.notificationId != null) {
        await _notifications.cancel(r.notificationId);
      }
    }
    await _dao.deleteByVehicleId(vehicleId);
  }

  /// Re-agenda todos los recordatorios activos desde la DB.
  /// Usado en boot recovery y app-open fallback.
  Future<void> rescheduleAll(
    List<Vehicle> vehicles,
    Future<List<MaintenanceStatus>> Function(int vehicleId) getStatuses,
    AppSettings settings,
  ) async {
    for (final vehicle in vehicles) {
      final statuses = await getStatuses(vehicle.id);
      await scheduleForVehicle(vehicle.id, statuses, settings, vehicle: vehicle);
    }
  }

  // ----------------------------------------------------------------
  // Private helpers
  // ----------------------------------------------------------------

  DateTime? _computeRemindAt(
    MaintenanceStatus status,
    AppSettings settings,
    Vehicle? vehicle,
  ) {
    if (status.nextDueDate != null) {
      return status.nextDueDate!.subtract(
        Duration(days: settings.daysBeforeDue),
      );
    }

    // Fallback: createdAt + intervalMonths - daysBefore
    if (status.neverServiced && vehicle != null) {
      final fallbackDue = DateTime(
        vehicle.createdAt.year,
        vehicle.createdAt.month + status.type.defaultIntervalMonths,
        vehicle.createdAt.day,
      );
      return fallbackDue.subtract(Duration(days: settings.daysBeforeDue));
    }

    return null;
  }
}
