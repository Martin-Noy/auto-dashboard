import 'package:drift/drift.dart';

import '../app_database.dart';
import '../mappers/interval_override_mapper.dart';
import '../../../domain/models/interval_override.dart';

part 'interval_override_dao.g.dart';

@DriftAccessor(tables: [IntervalOverrides])
class IntervalOverrideDao extends DatabaseAccessor<AppDatabase>
    with _$IntervalOverrideDaoMixin {
  IntervalOverrideDao(super.db);

  Future<List<IntervalOverride>> getByVehicleId(int vehicleId) async {
    final rows = await (db.select(db.intervalOverrides)
          ..where((t) => t.vehicleId.equals(vehicleId)))
        .get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Future<IntervalOverride?> getByVehicleAndType(
    int vehicleId,
    int maintenanceTypeId,
  ) async {
    final row = await (db.select(db.intervalOverrides)
          ..where(
            (t) =>
                t.vehicleId.equals(vehicleId) &
                t.maintenanceTypeId.equals(maintenanceTypeId),
          ))
        .getSingleOrNull();
    return row?.toDomain();
  }

  Future<int> upsert(IntervalOverride override) {
    return db.into(db.intervalOverrides).insertOnConflictUpdate(
          override.toInsertCompanion(),
        );
  }

  Future<void> deleteById(int id) async {
    await (db.delete(db.intervalOverrides)..where((t) => t.id.equals(id))).go();
  }
}
