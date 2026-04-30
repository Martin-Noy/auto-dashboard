import 'package:drift/drift.dart';

import '../app_database.dart';
import '../../../domain/models/vehicle.dart';

extension VehicleRowMapper on VehicleRow {
  Vehicle toDomain() => Vehicle(
        id: id,
        make: make,
        model: model,
        year: year,
        fuelType: fuelType,
        hasGnc: hasGnc != 0,
        currentKm: currentKm,
        lastKmUpdateAt: DateTime.fromMillisecondsSinceEpoch(
          lastKmUpdateAt,
          isUtc: true,
        ),
        createdAt: DateTime.fromMillisecondsSinceEpoch(
          createdAt,
          isUtc: true,
        ),
      );
}

extension VehicleToCompanion on Vehicle {
  VehiclesCompanion toCompanion() => VehiclesCompanion(
        id: Value(id),
        make: Value(make),
        model: Value(model),
        year: Value(year),
        fuelType: Value(fuelType),
        hasGnc: Value(hasGnc ? 1 : 0),
        currentKm: Value(currentKm),
        lastKmUpdateAt:
            Value(lastKmUpdateAt.toUtc().millisecondsSinceEpoch),
        createdAt: Value(createdAt.toUtc().millisecondsSinceEpoch),
      );

  VehiclesCompanion toInsertCompanion() => VehiclesCompanion.insert(
        make: make,
        model: model,
        year: year,
        fuelType: fuelType,
        hasGnc: Value(hasGnc ? 1 : 0),
        currentKm: currentKm,
        lastKmUpdateAt: lastKmUpdateAt.toUtc().millisecondsSinceEpoch,
        createdAt: createdAt.toUtc().millisecondsSinceEpoch,
      );
}
