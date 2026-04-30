import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db/daos/interval_override_dao.dart';
import '../db/daos/maintenance_type_dao.dart';
import '../db/daos/reminder_dao.dart';
import '../db/daos/service_record_dao.dart';
import '../db/daos/settings_dao.dart';
import '../db/daos/vehicle_dao.dart';
import '../../domain/services/notification_service.dart';
import '../../domain/services/reminder_scheduler.dart';
import 'database_provider.dart';

part 'dao_providers.g.dart';

@riverpod
VehicleDao vehicleDao(VehicleDaoRef ref) {
  return ref.watch(appDatabaseProvider).vehicleDao;
}

@riverpod
MaintenanceTypeDao maintenanceTypeDao(MaintenanceTypeDaoRef ref) {
  return ref.watch(appDatabaseProvider).maintenanceTypeDao;
}

@riverpod
ServiceRecordDao serviceRecordDao(ServiceRecordDaoRef ref) {
  return ref.watch(appDatabaseProvider).serviceRecordDao;
}

@riverpod
IntervalOverrideDao intervalOverrideDao(IntervalOverrideDaoRef ref) {
  return ref.watch(appDatabaseProvider).intervalOverrideDao;
}

@riverpod
ReminderDao reminderDao(ReminderDaoRef ref) {
  return ref.watch(appDatabaseProvider).reminderDao;
}

@riverpod
SettingsDao settingsDao(SettingsDaoRef ref) {
  return ref.watch(appDatabaseProvider).settingsDao;
}

/// Provider keepAlive que expone el singleton [NotificationService].
///
/// La instancia real se inyecta vía override en [main.dart] después de
/// [NotificationService.init]. Los tests lo sobrescriben con un fake.
@Riverpod(keepAlive: true)
NotificationService notificationService(NotificationServiceRef ref) {
  throw UnimplementedError(
    'notificationServiceProvider must be overridden in ProviderScope. '
    'Call NotificationService.init() in main.dart first.',
  );
}

/// Provider del [ReminderScheduler].
///
/// Lee tanto [notificationServiceProvider] como [reminderDaoProvider]
/// para construir el scheduler con sus dependencias inyectadas.
@riverpod
ReminderScheduler reminderScheduler(ReminderSchedulerRef ref) {
  return ReminderScheduler(
    notifications: ref.watch(notificationServiceProvider),
    reminderDao: ref.watch(reminderDaoProvider),
  );
}
