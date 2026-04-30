import 'package:freezed_annotation/freezed_annotation.dart';

part 'interval_data.freezed.dart';
part 'interval_data.g.dart';

@freezed
class ModelInterval with _$ModelInterval {
  const factory ModelInterval({
    required String make,
    required String model,
    required int oilChangeKm,
    required int oilChangeMonths,
    required int sparkPlugsKm,
    required int timingBeltKm,
    required int filtersKm,
    @Default(10000) int filterAirKm,
    @Default(40000) int filterFuelKm,
  }) = _ModelInterval;

  factory ModelInterval.fromJson(Map<String, dynamic> json) =>
      _$ModelIntervalFromJson(json);
}

@freezed
class GncModifiers with _$GncModifiers {
  const factory GncModifiers({
    required double oilChangeKmMultiplier,
    required double sparkPlugsKmMultiplier,
    required int valveCheckKm,
    required int valveCheckMonths,
  }) = _GncModifiers;

  factory GncModifiers.fromJson(Map<String, dynamic> json) =>
      _$GncModifiersFromJson(json);
}

@freezed
class IntervalData with _$IntervalData {
  const factory IntervalData({
    required ModelInterval defaults,
    required List<ModelIntervalEntry> models,
    required GncModifiers gncModifiers,
  }) = _IntervalData;

  factory IntervalData.fromJson(Map<String, dynamic> json) =>
      _$IntervalDataFromJson(json);
}

@freezed
class ModelIntervalEntry with _$ModelIntervalEntry {
  const factory ModelIntervalEntry({
    required String make,
    required String model,
    required List<String> fuel,
    required int yearFrom,
    required ModelInterval intervals,
  }) = _ModelIntervalEntry;

  factory ModelIntervalEntry.fromJson(Map<String, dynamic> json) =>
      _$ModelIntervalEntryFromJson(json);
}
