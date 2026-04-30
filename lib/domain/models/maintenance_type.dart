import 'package:freezed_annotation/freezed_annotation.dart';

part 'maintenance_type.freezed.dart';

@freezed
class MaintenanceType with _$MaintenanceType {
  const factory MaintenanceType({
    required int id,
    required String code,
    required String nameEs,
    required int defaultIntervalKm,
    required int defaultIntervalMonths,
  }) = _MaintenanceType;
}
