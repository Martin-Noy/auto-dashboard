import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/data/db/app_database.dart';
import 'package:auto_dashboard/data/providers/dao_providers.dart';
import 'package:auto_dashboard/data/providers/database_provider.dart';
import 'package:auto_dashboard/domain/models/app_settings.dart';
import 'package:auto_dashboard/domain/models/maintenance_status.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/domain/services/reminder_scheduler.dart';
import 'package:auto_dashboard/features/settings/providers/settings_providers.dart';

// ----------------------------------------------------------------
// Fake ReminderScheduler
// ----------------------------------------------------------------
class FakeReminderSchedulerForSettings {
  int cancelAllCallCount = 0;
  int scheduleAllCallCount = 0;

  Future<void> cancelForVehicle(int vehicleId) async {
    cancelAllCallCount++;
  }

  Future<void> scheduleForVehicle(
    int vehicleId,
    List<MaintenanceStatus> statuses,
    AppSettings settings, {
    Vehicle? vehicle,
  }) async {
    scheduleAllCallCount++;
  }

  Future<void> rescheduleAll(
    List<Vehicle> vehicles,
    Future<List<MaintenanceStatus>> Function(int vehicleId) getStatuses,
    AppSettings settings,
  ) async {
    scheduleAllCallCount++;
  }
}

void main() {
  late AppDatabase db;
  late ProviderContainer container;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.customSelect('SELECT 1').get();

    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        reminderSchedulerProvider.overrideWith(
          (ref) => ReminderScheduler(
            notifications: _FakeNotifications(),
            reminderDao: db.reminderDao,
          ),
        ),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  group('settingsMutationProvider — toggleNotifications', () {
    test('toggling notifications OFF updates DB to false', () async {
      final mutation =
          container.read(settingsMutationProvider.notifier);

      await mutation.toggleNotifications(enabled: false);

      final settings = await db.settingsDao.getSettings();
      expect(settings, isNotNull);
      expect(settings!.notificationsEnabled, isFalse);
    });

    test('toggling notifications ON updates DB to true', () async {
      // First disable
      await container.read(settingsMutationProvider.notifier)
          .toggleNotifications(enabled: false);
      // Then re-enable
      await container.read(settingsMutationProvider.notifier)
          .toggleNotifications(enabled: true);

      final settings = await db.settingsDao.getSettings();
      expect(settings, isNotNull);
      expect(settings!.notificationsEnabled, isTrue);
    });
  });

  group('settingsMutationProvider — updateDaysBefore', () {
    test('updateDaysBefore persists new value to DB', () async {
      await container.read(settingsMutationProvider.notifier)
          .updateDaysBefore(14);

      final settings = await db.settingsDao.getSettings();
      expect(settings, isNotNull);
      expect(settings!.daysBeforeDue, equals(14));
    });

    test('updateDaysBefore with different values produces correct result', () async {
      await container.read(settingsMutationProvider.notifier)
          .updateDaysBefore(3);

      final settings = await db.settingsDao.getSettings();
      expect(settings!.daysBeforeDue, equals(3));
    });
  });

  group('appSettingsProvider stream', () {
    test('emits current settings from DB', () async {
      final settings = await container.read(appSettingsProvider.future);

      expect(settings, isNotNull);
      expect(settings!.id, equals(1));
      expect(settings.defaultCurrency, equals('ARS'));
    });
  });
}

class _FakeNotifications {
  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {}
  Future<void> cancel(int id) async {}
  Future<void> cancelAll() async {}
}
