import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_record.freezed.dart';

@freezed
class ServiceRecord with _$ServiceRecord {
  const factory ServiceRecord({
    required int id,
    required int vehicleId,
    required int maintenanceTypeId,
    required DateTime serviceDate,
    required int kmAtService,
    double? cost,
    String? notes,
  }) = _ServiceRecord;
}
