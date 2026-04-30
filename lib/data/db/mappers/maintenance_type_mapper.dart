import 'package:drift/drift.dart';

import '../app_database.dart';
import '../../../domain/models/maintenance_type.dart';

extension MaintenanceTypeRowMapper on MaintenanceTypeRow {
  MaintenanceType toDomain() => MaintenanceType(
        id: id,
        code: code,
        nameEs: nameEs,
        defaultIntervalKm: defaultIntervalKm,
        defaultIntervalMonths: defaultIntervalMonths,
      );
}

extension MaintenanceTypeToCompanion on MaintenanceType {
  MaintenanceTypesCompanion toCompanion() => MaintenanceTypesCompanion(
        id: Value(id),
        code: Value(code),
        nameEs: Value(nameEs),
        defaultIntervalKm: Value(defaultIntervalKm),
        defaultIntervalMonths: Value(defaultIntervalMonths),
      );
}
