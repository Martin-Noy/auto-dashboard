import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder.freezed.dart';

@freezed
class Reminder with _$Reminder {
  const factory Reminder({
    required int id,
    required int vehicleId,
    required int maintenanceTypeId,
    int? remindAtKm,
    DateTime? remindAtDate,
    required bool isDismissed,
    int? notificationId,
  }) = _Reminder;
}
