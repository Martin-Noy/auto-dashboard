import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'daos/interval_override_dao.dart';
import 'daos/maintenance_type_dao.dart';
import 'daos/reminder_dao.dart';
import 'daos/service_record_dao.dart';
import 'daos/settings_dao.dart';
import 'daos/vehicle_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  include: {
    'tables/vehicles.drift',
    'tables/maintenance_types.drift',
    'tables/service_records.drift',
    'tables/interval_overrides.drift',
    'tables/reminders.drift',
    'tables/settings.drift',
  },
  daos: [
    VehicleDao,
    MaintenanceTypeDao,
    ServiceRecordDao,
    IntervalOverrideDao,
    ReminderDao,
    SettingsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'auto_dashboard'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _seedData();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.addColumn(reminders, reminders.notificationId);
            await m.addColumn(settings, settings.notificationsEnabled);
            await m.addColumn(settings, settings.daysBeforeDue);
          }
        },
      );

  Future<void> _seedData() async {
    // Seed maintenance types
    final types = [
      MaintenanceTypesCompanion.insert(
        code: 'oil_change',
        nameEs: 'Cambio de aceite',
        defaultIntervalKm: 10000,
        defaultIntervalMonths: 12,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'air_filter',
        nameEs: 'Filtro de aire',
        defaultIntervalKm: 20000,
        defaultIntervalMonths: 24,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'fuel_filter',
        nameEs: 'Filtro de combustible',
        defaultIntervalKm: 40000,
        defaultIntervalMonths: 48,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'spark_plugs',
        nameEs: 'Bujías',
        defaultIntervalKm: 40000,
        defaultIntervalMonths: 48,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'timing_belt',
        nameEs: 'Correa de distribución',
        defaultIntervalKm: 60000,
        defaultIntervalMonths: 60,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'brake_fluid',
        nameEs: 'Líquido de frenos',
        defaultIntervalKm: 40000,
        defaultIntervalMonths: 24,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'coolant',
        nameEs: 'Líquido refrigerante',
        defaultIntervalKm: 60000,
        defaultIntervalMonths: 24,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'gnc_valves',
        nameEs: 'Regulación de válvulas GNC',
        defaultIntervalKm: 50000,
        defaultIntervalMonths: 12,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'gnc_oblea',
        nameEs: 'Oblea GNC (RTO/Enargas)',
        defaultIntervalKm: 999999,
        defaultIntervalMonths: 12,
      ),
      MaintenanceTypesCompanion.insert(
        code: 'vtv',
        nameEs: 'VTV (Verificación Técnica Vehicular)',
        defaultIntervalKm: 999999,
        defaultIntervalMonths: 12,
      ),
    ];

    for (final type in types) {
      await into(maintenanceTypes).insert(
        type,
        mode: InsertMode.insertOrIgnore,
      );
    }

    // Upsert default settings (singleton row with id=1)
    await into(settings).insertOnConflictUpdate(
      const SettingsCompanion(
        id: Value(1),
        defaultCurrency: Value('ARS'),
        dateFormat: Value('dd/MM/yyyy'),
        kmWarningThreshold: Value(500),
        notificationsEnabled: Value(1),
        daysBeforeDue: Value(7),
      ),
    );
  }
}
