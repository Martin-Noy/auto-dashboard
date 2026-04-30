import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/data/providers/dao_providers.dart';
import 'package:auto_dashboard/data/providers/interval_data_provider.dart';
import 'package:auto_dashboard/domain/models/interval_data.dart';
import 'package:auto_dashboard/domain/models/maintenance_type.dart';
import 'package:auto_dashboard/domain/models/service_record.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/features/services/providers/maintenance_status_provider.dart';
import 'package:auto_dashboard/features/services/providers/maintenance_type_providers.dart';
import 'package:auto_dashboard/features/services/providers/service_record_providers.dart';
import 'package:auto_dashboard/features/vehicles/providers/vehicle_providers.dart';

import '../../../helpers/test_database.dart';

// ─── Fixtures ──────────────────────────────────────────────────────────────────

const _oilChangeType = MaintenanceType(
  id: 1,
  code: 'oil_change',
  nameEs: 'Cambio de aceite',
  defaultIntervalKm: 10000,
  defaultIntervalMonths: 12,
);

const _intervalData = IntervalData(
  defaults: ModelInterval(
    make: '',
    model: '',
    oilChangeKm: 10000,
    oilChangeMonths: 12,
    sparkPlugsKm: 40000,
    timingBeltKm: 60000,
    filtersKm: 20000,
  ),
  models: [],
  gncModifiers: GncModifiers(
    oilChangeKmMultiplier: 0.7,
    sparkPlugsKmMultiplier: 0.6,
    valveCheckKm: 50000,
    valveCheckMonths: 12,
  ),
);

Vehicle _makeVehicle(int id, {int currentKm = 50000}) {
  final now = DateTime.utc(2024, 1, 1);
  return Vehicle(
    id: id,
    make: 'Toyota',
    model: 'Corolla',
    year: 2020,
    fuelType: 'nafta',
    hasGnc: false,
    currentKm: currentKm,
    lastKmUpdateAt: now,
    createdAt: now,
  );
}

void main() {
  group('maintenanceStatusProvider', () {
    test('retorna lista vacía si no hay tipos de mantenimiento', () async {
      final vehicle = _makeVehicle(1, currentKm: 5000);

      final container = ProviderContainer(
        overrides: [
          vehicleByIdProvider(1).overrideWith((_) async => vehicle),
          serviceRecordsByVehicleProvider(1)
              .overrideWith((_) => Stream.value([])),
          maintenanceTypesProvider
              .overrideWith((_) => Stream.value([])),
          intervalOverridesByVehicleProvider(1)
              .overrideWith((_) async => []),
          intervalDataProvider.overrideWith((_) async => _intervalData),
        ],
      );
      addTearDown(container.dispose);

      final result =
          await container.read(maintenanceStatusProvider(1).future);
      expect(result, isEmpty);
    });

    test('neverServiced=true cuando no hay registros de service', () async {
      final vehicle = _makeVehicle(1, currentKm: 5000);

      final container = ProviderContainer(
        overrides: [
          vehicleByIdProvider(1).overrideWith((_) async => vehicle),
          serviceRecordsByVehicleProvider(1)
              .overrideWith((_) => Stream.value([])),
          maintenanceTypesProvider
              .overrideWith((_) => Stream.value([_oilChangeType])),
          intervalOverridesByVehicleProvider(1)
              .overrideWith((_) async => []),
          intervalDataProvider.overrideWith((_) async => _intervalData),
        ],
      );
      addTearDown(container.dispose);

      final result =
          await container.read(maintenanceStatusProvider(1).future);

      expect(result, hasLength(1));
      expect(result.first.neverServiced, isTrue);
      expect(result.first.type.code, equals('oil_change'));
    });

    test('computa nextDueKm correcto con service previo', () async {
      final vehicle = _makeVehicle(1, currentKm: 32000);
      final record = ServiceRecord(
        id: 1,
        vehicleId: 1,
        maintenanceTypeId: 1,
        serviceDate:
            DateTime.now().toUtc().subtract(const Duration(days: 10)),
        kmAtService: 30000,
      );

      final container = ProviderContainer(
        overrides: [
          vehicleByIdProvider(1).overrideWith((_) async => vehicle),
          serviceRecordsByVehicleProvider(1)
              .overrideWith((_) => Stream.value([record])),
          maintenanceTypesProvider
              .overrideWith((_) => Stream.value([_oilChangeType])),
          intervalOverridesByVehicleProvider(1)
              .overrideWith((_) async => []),
          intervalDataProvider.overrideWith((_) async => _intervalData),
        ],
      );
      addTearDown(container.dispose);

      final result =
          await container.read(maintenanceStatusProvider(1).future);

      expect(result.first.nextDueKm, equals(40000)); // 30000 + 10000
      expect(result.first.isOverdue, isFalse);
    });
  });

  group('maintenanceStatusProvider — integration with real DB', () {
    test('funciona con un vehículo real en la DB', () async {
      final db = await openTestDatabase();
      addTearDown(db.close);

      final now = DateTime.utc(2024, 1, 1);
      final vehicleId = await db.vehicleDao.insert(
        Vehicle(
          id: 0,
          make: 'Toyota',
          model: 'Corolla',
          year: 2020,
          fuelType: 'nafta',
          hasGnc: false,
          currentKm: 5000,
          lastKmUpdateAt: now,
          createdAt: now,
        ),
      );

      final container = ProviderContainer(
        overrides: [
          vehicleDaoProvider.overrideWithValue(db.vehicleDao),
          serviceRecordDaoProvider.overrideWithValue(db.serviceRecordDao),
          maintenanceTypeDaoProvider.overrideWithValue(db.maintenanceTypeDao),
          intervalOverrideDaoProvider
              .overrideWithValue(db.intervalOverrideDao),
          intervalDataProvider.overrideWith((_) async => _intervalData),
        ],
      );
      addTearDown(container.dispose);

      final result = await container
          .read(maintenanceStatusProvider(vehicleId).future);

      // La DB tiene 10 tipos de mantenimiento seeded — todos neverServiced
      expect(result, isNotEmpty);
      expect(result.every((s) => s.neverServiced), isTrue);
    });
  });
}
