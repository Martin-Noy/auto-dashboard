import 'package:drift/drift.dart';

import '../app_database.dart';
import '../mappers/vehicle_mapper.dart';
import '../../../domain/models/vehicle.dart';

part 'vehicle_dao.g.dart';

@DriftAccessor(tables: [Vehicles])
class VehicleDao extends DatabaseAccessor<AppDatabase>
    with _$VehicleDaoMixin {
  VehicleDao(super.db);

  Future<List<Vehicle>> getAll() async {
    final rows = await db.select(db.vehicles).get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Stream<List<Vehicle>> watchAll() {
    return db.select(db.vehicles).watch().map(
          (rows) => rows.map((r) => r.toDomain()).toList(),
        );
  }

  Future<Vehicle?> getById(int id) async {
    final row = await (db.select(db.vehicles)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row?.toDomain();
  }

  Future<int> insert(Vehicle vehicle) {
    return db.into(db.vehicles).insert(vehicle.toInsertCompanion());
  }

  Future<void> updateVehicle(Vehicle vehicle) {
    return (db.update(db.vehicles)..where((t) => t.id.equals(vehicle.id)))
        .write(vehicle.toCompanion());
  }

  Future<void> deleteById(int id) async {
    await (db.delete(db.vehicles)..where((t) => t.id.equals(id))).go();
  }
}
