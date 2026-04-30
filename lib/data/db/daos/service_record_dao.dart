import 'package:drift/drift.dart';

import '../app_database.dart';
import '../mappers/service_record_mapper.dart';
import '../../../domain/models/service_record.dart';

part 'service_record_dao.g.dart';

@DriftAccessor(tables: [ServiceRecords])
class ServiceRecordDao extends DatabaseAccessor<AppDatabase>
    with _$ServiceRecordDaoMixin {
  ServiceRecordDao(super.db);

  Future<List<ServiceRecord>> getAll() async {
    final rows = await db.select(db.serviceRecords).get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Future<List<ServiceRecord>> getByVehicleId(int vehicleId) async {
    final rows = await (db.select(db.serviceRecords)
          ..where((t) => t.vehicleId.equals(vehicleId)))
        .get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Stream<List<ServiceRecord>> watchByVehicleId(int vehicleId) {
    return (db.select(db.serviceRecords)
          ..where((t) => t.vehicleId.equals(vehicleId)))
        .watch()
        .map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  Future<int> insert(ServiceRecord record) {
    return db.into(db.serviceRecords).insert(record.toInsertCompanion());
  }

  Future<ServiceRecord?> getById(int vehicleId, int id) async {
    final row = await (db.select(db.serviceRecords)
          ..where(
            (t) => t.vehicleId.equals(vehicleId) & t.id.equals(id),
          ))
        .getSingleOrNull();
    return row?.toDomain();
  }

  Future<void> updateRecord(ServiceRecord record) async {
    await db
        .update(db.serviceRecords)
        .replace(record.toCompanion());
  }

  Future<void> deleteById(int id) async {
    await (db.delete(db.serviceRecords)..where((t) => t.id.equals(id))).go();
  }
}
