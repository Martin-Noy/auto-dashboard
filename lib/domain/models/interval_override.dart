import 'package:freezed_annotation/freezed_annotation.dart';

part 'interval_override.freezed.dart';
part 'interval_override.g.dart';

@freezed
class IntervalOverride with _$IntervalOverride {
  const factory IntervalOverride({
    required int id,
    required int vehicleId,
    required int maintenanceTypeId,
    required int intervalKm,
    required int intervalMonths,
  }) = _IntervalOverride;

  factory IntervalOverride.fromJson(Map<String, dynamic> json) =>
      _$IntervalOverrideFromJson(json);
}
