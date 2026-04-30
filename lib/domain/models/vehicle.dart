import 'package:freezed_annotation/freezed_annotation.dart';

part 'vehicle.freezed.dart';

@freezed
class Vehicle with _$Vehicle {
  const factory Vehicle({
    required int id,
    required String make,
    required String model,
    required int year,
    required String fuelType,
    required bool hasGnc,
    required int currentKm,
    required DateTime lastKmUpdateAt,
    required DateTime createdAt,
  }) = _Vehicle;
}
