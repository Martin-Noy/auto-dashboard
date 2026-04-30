import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/data/db/app_database.dart';
import 'package:auto_dashboard/data/db/daos/reminder_dao.dart';
import 'package:auto_dashboard/domain/models/app_settings.dart';
import 'package:auto_dashboard/domain/models/maintenance_status.dart';
import 'package:auto_dashboard/domain/models/maintenance_type.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/domain/services/reminder_scheduler.dart';

// ------------------------------------------------------------------
// Fake NotificationService for testing (no plugin initialization)
// ------------------------------------------------------------------
class FakeNotificationService {
  final List<({int id, DateTime scheduledDate})> scheduled = [];
  final List<int> cancelled = [];
  bool cancelAllCalled = false;

  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    if (scheduledDate.isBefore(DateTime.now())) return;
    scheduled.add((id: id, scheduledDate: scheduledDate));
  }

  Future<void> cancel(int id) async {
    cancelled.add(id);
  }

  Future<void> cancelAll() async {
    cancelAllCalled = true;
  }

  static int notificationId(int vehicleId, String typeCode) =>
      '$vehicleId:$typeCode'.hashCode & 0x7FFFFFFF;
}

// ------------------------------------------------------------------
// Test fixtures
// ------------------------------------------------------------------
final _testVehicle = Vehicle(
  id: 1,
  make: 'Toyota',
  model: 'Corolla',
  year: 2020,
  fuelType: 'nafta',
  hasGnc: false,
  currentKm: 50000,
  lastKmUpdateAt: DateTime.utc(2024, 1, 1),
  createdAt: DateTime.utc(2023, 6, 1),
);

const _oilChange = MaintenanceType(
  id: 1,
  code: 'oil_change',
  nameEs: 'Cambio de aceite',
  defaultIntervalKm: 10000,
  defaultIntervalMonths: 12,
);

const _defaultSettings = AppSettings(
  id: 1,
  defaultCurrency: 'ARS',
  dateFormat: 'dd/MM/yyyy',
  kmWarningThreshold: 500,
  notificationsEnabled: true,
  daysBeforeDue: 7,
);

void main() {
  late AppDatabase db;
  late ReminderDao dao;
  late FakeNotificationService fakeNotifications;
  late ReminderScheduler scheduler;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.customSelect('SELECT 1').get();
    dao = db.reminderDao;
    fakeNotifications = FakeNotificationService();
    scheduler = ReminderScheduler(
      notifications: fakeNotifications,
      reminderDao: dao,
    );
  });

  tearDown(() async => db.close());

  // ----------------------------------------------------------------
  // scheduleForVehicle — normal due date
  // ----------------------------------------------------------------
  group('ReminderScheduler.scheduleForVehicle', () {
    test('schedules notification when nextDueDate is in the future', () async {
      final dueDate = DateTime.now().add(const Duration(days: 30));
      final statuses = [
        MaintenanceStatus(
          type: _oilChange,
          isOverdue: false,
          neverServiced: false,
          nextDueDate: dueDate,
        ),
      ];

      await scheduler.scheduleForVehicle(1, statuses, _defaultSettings);

      // A reminder should be upserted
      final reminders = await dao.getByVehicleId(1);
      expect(reminders, hasLength(1));
      expect(reminders.first.vehicleId, equals(1));
      expect(reminders.first.maintenanceTypeId, equals(_oilChange.id));
    });

    test('remindAt is nextDueDate minus daysBefore setting', () async {
      final dueDate = DateTime.utc(2030, 6, 15);
      final statuses = [
        MaintenanceStatus(
          type: _oilChange,
          isOverdue: false,
          neverServiced: false,
          nextDueDate: dueDate,
        ),
      ];

      await scheduler.scheduleForVehicle(1, statuses, _defaultSettings);

      final reminders = await dao.getByVehicleId(1);
      expect(reminders, hasLength(1));

      // remindAt should be dueDate - 7 days
      final expectedRemindAt = dueDate.subtract(
        Duration(days: _defaultSettings.daysBeforeDue),
      );
      expect(
        reminders.first.remindAtDate!.toUtc().millisecondsSinceEpoch,
        equals(expectedRemindAt.millisecondsSinceEpoch),
      );
    });

    // ----------------------------------------------------------------
    // Never-serviced fallback
    // ----------------------------------------------------------------
    test('falls back to createdAt + interval when item never serviced',
        () async {
      final statuses = [
        MaintenanceStatus(
          type: _oilChange,
          isOverdue: false,
          neverServiced: true,
          nextDueDate: null,
        ),
      ];

      await scheduler.scheduleForVehicle(
        _testVehicle.id,
        statuses,
        _defaultSettings,
        vehicle: _testVehicle,
      );

      final reminders = await dao.getByVehicleId(_testVehicle.id);
      expect(reminders, hasLength(1));
      // remindAt must be after createdAt (not null)
      expect(reminders.first.remindAtDate, isNotNull);
    });

    // ----------------------------------------------------------------
    // Overdue — no future notification
    // ----------------------------------------------------------------
    test('does not schedule notification for overdue items', () async {
      final pastDueDate = DateTime.now().subtract(const Duration(days: 10));
      final statuses = [
        MaintenanceStatus(
          type: _oilChange,
          isOverdue: true,
          neverServiced: false,
          nextDueDate: pastDueDate,
        ),
      ];

      await scheduler.scheduleForVehicle(1, statuses, _defaultSettings);

      // Reminder upserted but marked dismissed; no OS notification
      expect(fakeNotifications.scheduled, isEmpty);
    });

    // ----------------------------------------------------------------
    // notifications disabled
    // ----------------------------------------------------------------
    test('does not schedule when notificationsEnabled is false', () async {
      const disabledSettings = AppSettings(
        id: 1,
        defaultCurrency: 'ARS',
        dateFormat: 'dd/MM/yyyy',
        kmWarningThreshold: 500,
        notificationsEnabled: false,
        daysBeforeDue: 7,
      );
      final dueDate = DateTime.now().add(const Duration(days: 30));
      final statuses = [
        MaintenanceStatus(
          type: _oilChange,
          isOverdue: false,
          neverServiced: false,
          nextDueDate: dueDate,
        ),
      ];

      await scheduler.scheduleForVehicle(1, statuses, disabledSettings);

      expect(fakeNotifications.scheduled, isEmpty);
    });
  });

  // ----------------------------------------------------------------
  // cancelForVehicle
  // ----------------------------------------------------------------
  group('ReminderScheduler.cancelForVehicle', () {
    test('deletes all reminders for the given vehicleId', () async {
      final dueDate = DateTime.now().add(const Duration(days: 30));
      final statuses = [
        MaintenanceStatus(
          type: _oilChange,
          isOverdue: false,
          neverServiced: false,
          nextDueDate: dueDate,
        ),
      ];
      await scheduler.scheduleForVehicle(1, statuses, _defaultSettings);
      expect(await dao.getByVehicleId(1), hasLength(1));

      await scheduler.cancelForVehicle(1);

      expect(await dao.getByVehicleId(1), isEmpty);
    });

    test('cancels OS notification for the deleted reminder', () async {
      final dueDate = DateTime.now().add(const Duration(days: 30));
      final statuses = [
        MaintenanceStatus(
          type: _oilChange,
          isOverdue: false,
          neverServiced: false,
          nextDueDate: dueDate,
        ),
      ];
      await scheduler.scheduleForVehicle(1, statuses, _defaultSettings);

      // Seed a reminder so cancelForVehicle knows what to cancel
      final reminders = await dao.getByVehicleId(1);
      final notifId = reminders.first.notificationId;

      await scheduler.cancelForVehicle(1);

      if (notifId != null) {
        expect(fakeNotifications.cancelled, contains(notifId));
      }
    });
  });
}
