import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../db/daos/interval_override_dao.dart';
import '../db/daos/maintenance_type_dao.dart';
import '../db/daos/reminder_dao.dart';
import '../db/daos/service_record_dao.dart';
import '../db/daos/settings_dao.dart';
import '../db/daos/vehicle_dao.dart';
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
