import 'package:drift/drift.dart';

import '../app_database.dart';
import '../../../domain/models/service_record.dart';

extension ServiceRecordRowMapper on ServiceRecordRow {
  ServiceRecord toDomain() => ServiceRecord(
        id: id,
        vehicleId: vehicleId,
        maintenanceTypeId: maintenanceTypeId,
        serviceDate: DateTime.fromMillisecondsSinceEpoch(
          serviceDate,
          isUtc: true,
        ),
        kmAtService: kmAtService,
        cost: cost,
        notes: notes,
      );
}

extension ServiceRecordToCompanion on ServiceRecord {
  ServiceRecordsCompanion toCompanion() => ServiceRecordsCompanion(
        id: Value(id),
        vehicleId: Value(vehicleId),
        maintenanceTypeId: Value(maintenanceTypeId),
        serviceDate: Value(serviceDate.toUtc().millisecondsSinceEpoch),
        kmAtService: Value(kmAtService),
        cost: Value(cost),
        notes: Value(notes),
      );

  ServiceRecordsCompanion toInsertCompanion() => ServiceRecordsCompanion.insert(
        vehicleId: vehicleId,
        maintenanceTypeId: maintenanceTypeId,
        serviceDate: serviceDate.toUtc().millisecondsSinceEpoch,
        kmAtService: kmAtService,
        cost: Value(cost),
        notes: Value(notes),
      );
}
