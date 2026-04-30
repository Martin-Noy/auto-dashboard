import 'package:drift/drift.dart';

import '../app_database.dart';
import '../../../domain/models/interval_override.dart';

extension IntervalOverrideRowMapper on IntervalOverrideRow {
  IntervalOverride toDomain() => IntervalOverride(
        id: id,
        vehicleId: vehicleId,
        maintenanceTypeId: maintenanceTypeId,
        intervalKm: intervalKm,
        intervalMonths: intervalMonths,
      );
}

extension IntervalOverrideToCompanion on IntervalOverride {
  IntervalOverridesCompanion toCompanion() => IntervalOverridesCompanion(
        id: Value(id),
        vehicleId: Value(vehicleId),
        maintenanceTypeId: Value(maintenanceTypeId),
        intervalKm: Value(intervalKm),
        intervalMonths: Value(intervalMonths),
      );

  IntervalOverridesCompanion toInsertCompanion() =>
      IntervalOverridesCompanion.insert(
        vehicleId: vehicleId,
        maintenanceTypeId: maintenanceTypeId,
        intervalKm: intervalKm,
        intervalMonths: intervalMonths,
      );
}
