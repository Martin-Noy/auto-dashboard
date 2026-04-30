// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interval_override.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IntervalOverrideImpl _$$IntervalOverrideImplFromJson(
        Map<String, dynamic> json) =>
    _$IntervalOverrideImpl(
      id: (json['id'] as num).toInt(),
      vehicleId: (json['vehicle_id'] as num).toInt(),
      maintenanceTypeId: (json['maintenance_type_id'] as num).toInt(),
      intervalKm: (json['interval_km'] as num).toInt(),
      intervalMonths: (json['interval_months'] as num).toInt(),
    );

Map<String, dynamic> _$$IntervalOverrideImplToJson(
        _$IntervalOverrideImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicle_id': instance.vehicleId,
      'maintenance_type_id': instance.maintenanceTypeId,
      'interval_km': instance.intervalKm,
      'interval_months': instance.intervalMonths,
    };
