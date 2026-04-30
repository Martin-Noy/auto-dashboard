import 'package:freezed_annotation/freezed_annotation.dart';

import 'maintenance_type.dart';

part 'maintenance_status.freezed.dart';

/// Estado de mantenimiento calculado para un tipo específico y un vehículo.
///
/// Los campos de fecha y km son nullable porque el vehículo puede nunca
/// haber realizado ese tipo de servicio ([neverServiced] = true).
/// [daysUntilDue] y [kmUntilDue] negativos indican "vencido por N días/km".
@freezed
class MaintenanceStatus with _$MaintenanceStatus {
  const factory MaintenanceStatus({
    required MaintenanceType type,
    required bool isOverdue,
    required bool neverServiced,
    DateTime? lastServiceDate,
    int? lastServiceKm,
    DateTime? nextDueDate,
    int? nextDueKm,
    int? daysUntilDue,
    int? kmUntilDue,
  }) = _MaintenanceStatus;
}
