// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interval_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ModelIntervalImpl _$$ModelIntervalImplFromJson(Map<String, dynamic> json) =>
    _$ModelIntervalImpl(
      make: json['make'] as String,
      model: json['model'] as String,
      oilChangeKm: (json['oil_change_km'] as num).toInt(),
      oilChangeMonths: (json['oil_change_months'] as num).toInt(),
      sparkPlugsKm: (json['spark_plugs_km'] as num).toInt(),
      timingBeltKm: (json['timing_belt_km'] as num).toInt(),
      filtersKm: (json['filters_km'] as num).toInt(),
      filterAirKm: (json['filter_air_km'] as num?)?.toInt() ?? 10000,
      filterFuelKm: (json['filter_fuel_km'] as num?)?.toInt() ?? 40000,
    );

Map<String, dynamic> _$$ModelIntervalImplToJson(_$ModelIntervalImpl instance) =>
    <String, dynamic>{
      'make': instance.make,
      'model': instance.model,
      'oil_change_km': instance.oilChangeKm,
      'oil_change_months': instance.oilChangeMonths,
      'spark_plugs_km': instance.sparkPlugsKm,
      'timing_belt_km': instance.timingBeltKm,
      'filters_km': instance.filtersKm,
      'filter_air_km': instance.filterAirKm,
      'filter_fuel_km': instance.filterFuelKm,
    };

_$GncModifiersImpl _$$GncModifiersImplFromJson(Map<String, dynamic> json) =>
    _$GncModifiersImpl(
      oilChangeKmMultiplier:
          (json['oil_change_km_multiplier'] as num).toDouble(),
      sparkPlugsKmMultiplier:
          (json['spark_plugs_km_multiplier'] as num).toDouble(),
      valveCheckKm: (json['valve_check_km'] as num).toInt(),
      valveCheckMonths: (json['valve_check_months'] as num).toInt(),
    );

Map<String, dynamic> _$$GncModifiersImplToJson(_$GncModifiersImpl instance) =>
    <String, dynamic>{
      'oil_change_km_multiplier': instance.oilChangeKmMultiplier,
      'spark_plugs_km_multiplier': instance.sparkPlugsKmMultiplier,
      'valve_check_km': instance.valveCheckKm,
      'valve_check_months': instance.valveCheckMonths,
    };

_$IntervalDataImpl _$$IntervalDataImplFromJson(Map<String, dynamic> json) =>
    _$IntervalDataImpl(
      defaults:
          ModelInterval.fromJson(json['defaults'] as Map<String, dynamic>),
      models: (json['models'] as List<dynamic>)
          .map((e) => ModelIntervalEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      gncModifiers:
          GncModifiers.fromJson(json['gnc_modifiers'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$IntervalDataImplToJson(_$IntervalDataImpl instance) =>
    <String, dynamic>{
      'defaults': instance.defaults.toJson(),
      'models': instance.models.map((e) => e.toJson()).toList(),
      'gnc_modifiers': instance.gncModifiers.toJson(),
    };

_$ModelIntervalEntryImpl _$$ModelIntervalEntryImplFromJson(
        Map<String, dynamic> json) =>
    _$ModelIntervalEntryImpl(
      make: json['make'] as String,
      model: json['model'] as String,
      fuel: (json['fuel'] as List<dynamic>).map((e) => e as String).toList(),
      yearFrom: (json['year_from'] as num).toInt(),
      intervals:
          ModelInterval.fromJson(json['intervals'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ModelIntervalEntryImplToJson(
        _$ModelIntervalEntryImpl instance) =>
    <String, dynamic>{
      'make': instance.make,
      'model': instance.model,
      'fuel': instance.fuel,
      'year_from': instance.yearFrom,
      'intervals': instance.intervals.toJson(),
    };
