import 'package:drift/drift.dart';

import '../app_database.dart';
import '../mappers/maintenance_type_mapper.dart';
import '../../../domain/models/maintenance_type.dart';

part 'maintenance_type_dao.g.dart';

@DriftAccessor(tables: [MaintenanceTypes])
class MaintenanceTypeDao extends DatabaseAccessor<AppDatabase>
    with _$MaintenanceTypeDaoMixin {
  MaintenanceTypeDao(super.db);

  Future<List<MaintenanceType>> getAll() async {
    final rows = await db.select(db.maintenanceTypes).get();
    return rows.map((r) => r.toDomain()).toList();
  }

  Stream<List<MaintenanceType>> watchAll() {
    return db.select(db.maintenanceTypes).watch().map(
          (rows) => rows.map((r) => r.toDomain()).toList(),
        );
  }

  Future<MaintenanceType?> getByCode(String code) async {
    final row = await (db.select(db.maintenanceTypes)
          ..where((t) => t.code.equals(code)))
        .getSingleOrNull();
    return row?.toDomain();
  }
}
