import 'package:drift/drift.dart';

import '../app_database.dart';
import '../../../domain/models/reminder.dart';

extension ReminderRowMapper on ReminderRow {
  Reminder toDomain() => Reminder(
        id: id,
        vehicleId: vehicleId,
        maintenanceTypeId: maintenanceTypeId,
        remindAtKm: remindAtKm,
        remindAtDate: remindAtDate != null
            ? DateTime.fromMillisecondsSinceEpoch(remindAtDate!, isUtc: true)
            : null,
        isDismissed: isDismissed != 0,
      );
}

extension ReminderToCompanion on Reminder {
  RemindersCompanion toInsertCompanion() => RemindersCompanion.insert(
        vehicleId: vehicleId,
        maintenanceTypeId: maintenanceTypeId,
        remindAtKm: Value(remindAtKm),
        remindAtDate: Value(
          remindAtDate?.toUtc().millisecondsSinceEpoch,
        ),
        isDismissed: Value(isDismissed ? 1 : 0),
      );
}
