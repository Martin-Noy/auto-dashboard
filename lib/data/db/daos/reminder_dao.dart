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

  Stream<List<Reminder>> watchByVehicleId(int vehicleId) {
    return (db.select(db.reminders)
          ..where((t) => t.vehicleId.equals(vehicleId)))
        .watch()
        .map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  Future<int> insert(Reminder reminder) {
    return db.into(db.reminders).insert(reminder.toInsertCompanion());
  }

  Future<void> deleteById(int id) async {
    await (db.delete(db.reminders)..where((t) => t.id.equals(id))).go();
  }
}
