import 'package:auto_dashboard/domain/models/interval_override.dart';
import 'package:auto_dashboard/domain/models/maintenance_type.dart';
import 'package:auto_dashboard/domain/models/service_record.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';

final kTestVehicle = Vehicle(
  id: 1,
  make: 'Toyota',
  model: 'Corolla',
  year: 2020,
  fuelType: 'nafta',
  hasGnc: false,
  currentKm: 50000,
  lastKmUpdateAt: DateTime.utc(2024, 1, 1),
  createdAt: DateTime.utc(2023, 6, 1),
);

const kTestMaintenanceType = MaintenanceType(
  id: 1,
  code: 'oil_change',
  nameEs: 'Cambio de aceite',
  defaultIntervalKm: 10000,
  defaultIntervalMonths: 12,
);

final kTestServiceRecord = ServiceRecord(
  id: 1,
  vehicleId: 1,
  maintenanceTypeId: 1,
  serviceDate: DateTime.utc(2023, 12, 1),
  kmAtService: 40000,
  cost: 15000,
  notes: 'Service completo',
);

const kTestIntervalOverride = IntervalOverride(
  id: 1,
  vehicleId: 1,
  maintenanceTypeId: 1,
  intervalKm: 8000,
  intervalMonths: 6,
);
