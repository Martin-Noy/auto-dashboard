import 'package:drift/drift.dart';

import '../app_database.dart';
import '../mappers/reminder_mapper.dart';
import '../../../domain/models/reminder.dart';

part 'reminder_dao.g.dart';

@DriftAccessor(tables: [Reminders])
class ReminderDao extends DatabaseAccessor<AppDatabase>
    with _$ReminderDaoMixin {
  ReminderDao(super.db);

  Future<List<Reminder>> getByVehicleId(int vehicleId) async {
    final rows = await (db.select(db.reminders)
          ..where((t) => t.vehicleId.equals(vehicleId)))
        .get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Future<List<Reminder>> getAll() async {
    final rows = await db.select(db.reminders).get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Future<List<Reminder>> getActive() async {
    final rows = await (db.select(db.reminders)
          ..where((t) => t.isDismissed.equals(0)))
        .get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Stream<List<Reminder>> watchByVehicleId(int vehicleId) {
    return (db.select(db.reminders)
          ..where((t) => t.vehicleId.equals(vehicleId)))
        .watch()
        .map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  Future<int> insert(Reminder reminder) {
    return db.into(db.reminders).insert(reminder.toInsertCompanion());
  }

  /// Upserta un reminder por vehicleId + maintenanceTypeId.
  /// Si ya existe uno para ese par, lo actualiza; si no, lo inserta.
  Future<void> upsertByVehicleAndType(Reminder reminder) async {
    final existing = await (db.select(db.reminders)
          ..where(
            (t) =>
                t.vehicleId.equals(reminder.vehicleId) &
                t.maintenanceTypeId.equals(reminder.maintenanceTypeId),
          ))
        .getSingleOrNull();

    if (existing != null) {
      final toUpdate = reminder.copyWith(id: existing.id);
      await (db.update(db.reminders)
            ..where((t) => t.id.equals(existing.id)))
          .write(toUpdate.toUpsertCompanion());
    } else {
      await db.into(db.reminders).insert(reminder.toInsertCompanion());
    }
  }

  Future<void> deleteByVehicleId(int vehicleId) async {
    await (db.delete(db.reminders)
          ..where((t) => t.vehicleId.equals(vehicleId)))
        .go();
  }

  Future<void> deleteById(int id) async {
    await (db.delete(db.reminders)..where((t) => t.id.equals(id))).go();
  }
}
