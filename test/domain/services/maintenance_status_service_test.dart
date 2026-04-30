import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/domain/models/interval_data.dart';
import 'package:auto_dashboard/domain/models/interval_override.dart';
import 'package:auto_dashboard/domain/models/maintenance_type.dart';
import 'package:auto_dashboard/domain/models/service_record.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/domain/services/interval_service.dart';
import 'package:auto_dashboard/domain/services/maintenance_calculator.dart';
import 'package:auto_dashboard/domain/services/maintenance_status_service.dart';

// ─── Fixtures ──────────────────────────────────────────────────────────────────

const _oilChangeType = MaintenanceType(
  id: 1,
  code: 'oil_change',
  nameEs: 'Cambio de aceite',
  defaultIntervalKm: 10000,
  defaultIntervalMonths: 12,
);

const _sparkPlugsType = MaintenanceType(
  id: 2,
  code: 'spark_plugs',
  nameEs: 'Bujías',
  defaultIntervalKm: 40000,
  defaultIntervalMonths: 48,
);

/// Vehículo base: 50000 km actuales, creado en 2024-01-01, sin GNC.
Vehicle _makeVehicle({
  int currentKm = 50000,
  bool hasGnc = false,
  DateTime? createdAt,
}) {
  final created = createdAt ?? DateTime.utc(2024, 1, 1);
  return Vehicle(
    id: 1,
    make: 'Toyota',
    model: 'Corolla',
    year: 2020,
    fuelType: 'nafta',
    hasGnc: hasGnc,
    currentKm: currentKm,
    lastKmUpdateAt: created,
    createdAt: created,
  );
}

/// IntervalData con aceite a 10000 km / 12 meses y bujías a 40000 km / 48 meses.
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

ServiceRecord _makeOilRecord({
  required int km,
  required DateTime date,
}) =>
    ServiceRecord(
      id: 1,
      vehicleId: 1,
      maintenanceTypeId: 1, // oil_change id
      serviceDate: date,
      kmAtService: km,
    );

void main() {
  late MaintenanceStatusService service;

  setUp(() {
    service = MaintenanceStatusService(
      intervalService: IntervalService(),
      calculator: MaintenanceCalculator(),
    );
  });

  group('Scenario: Status with prior service', () {
    // GIVEN vehicle has one oil change at 30000 km on 2025-01-01
    // AND oil interval is 10000 km / 12 months (= 360 days internamente)
    // THEN nextDueKm = 40000, nextDueDate = 2025-01-01 + 360 days
    test('nextDueKm y nextDueDate correctos con service previo', () {
      final vehicle = _makeVehicle(currentKm: 32000);
      final serviceDate = DateTime.utc(2025, 1, 1);
      final oilRecord = _makeOilRecord(km: 30000, date: serviceDate);

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oilRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses, hasLength(1));
      final status = statuses.first;
      expect(status.type.code, equals('oil_change'));
      expect(status.nextDueKm, equals(40000));
      expect(status.neverServiced, isFalse);
      expect(status.lastServiceKm, equals(30000));
      // nextDueDate = 2025-01-01 + 12 * 30 days = 2025-12-27
      final expectedDueDate = serviceDate.add(const Duration(days: 12 * 30));
      expect(status.nextDueDate, equals(expectedDueDate));
    });

    test('kmUntilDue positivo cuando no está vencido por km', () {
      final vehicle = _makeVehicle(currentKm: 32000);
      // Fecha MUY reciente para que no esté vencido por fecha tampoco
      final recentDate = DateTime.now().toUtc().subtract(const Duration(days: 10));
      final oilRecord = _makeOilRecord(km: 30000, date: recentDate);

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oilRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses.first.kmUntilDue, equals(8000)); // 40000 - 32000
      expect(statuses.first.isOverdue, isFalse);
    });
  });

  group('Scenario: No prior service — uses createdAt baseline', () {
    // GIVEN vehicle has no oil change records and was created on 2024-06-01
    // WHEN computeAll called
    // THEN baseline date = 2024-06-01, baseline km = 0
    test('usa createdAt como baseline y km=0', () {
      final created = DateTime.utc(2024, 6, 1);
      final vehicle = _makeVehicle(currentKm: 5000, createdAt: created);

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [], // sin registros
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses, hasLength(1));
      final status = statuses.first;
      expect(status.neverServiced, isTrue);
      expect(status.lastServiceDate, isNull);
      expect(status.lastServiceKm, isNull);
      // nextDueKm = 0 + 10000 = 10000
      expect(status.nextDueKm, equals(10000));
    });

    test('neverServiced=true cuando vehicle tiene múltiples tipos y ningún registro', () {
      final vehicle = _makeVehicle(currentKm: 1000);

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [],
        maintenanceTypes: [_oilChangeType, _sparkPlugsType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses, hasLength(2));
      expect(statuses.every((s) => s.neverServiced), isTrue);
    });
  });

  group('Scenario: GNC modifier applied', () {
    // GIVEN vehicle has hasGnc = true, oil interval 10000 km
    // WHEN computeAll called
    // THEN nextDueKm uses halved interval (10000 * 0.7 = 7000)
    test('aplica modificador GNC al km interval del aceite', () {
      final vehicle = _makeVehicle(currentKm: 5000, hasGnc: true);
      final oilRecord = _makeOilRecord(km: 0, date: DateTime.utc(2024, 1, 1));

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oilRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses, hasLength(1));
      // GNC: 10000 * 0.7 = 7000 → nextDueKm = 0 + 7000 = 7000
      expect(statuses.first.nextDueKm, equals(7000));
    });

    test('sin GNC usa intervalo normal', () {
      final vehicle = _makeVehicle(currentKm: 5000, hasGnc: false);
      final oilRecord = _makeOilRecord(km: 0, date: DateTime.utc(2024, 1, 1));

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oilRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      // Sin GNC: 10000 → nextDueKm = 0 + 10000 = 10000
      expect(statuses.first.nextDueKm, equals(10000));
    });
  });

  group('Scenario: Interval override takes precedence', () {
    // GIVEN vehicle has override for oil_change at 5000 km
    // AND seed defines 10000 km
    // THEN nextDueKm uses 5000 km
    test('override tiene precedencia sobre el JSON seed', () {
      final vehicle = _makeVehicle(currentKm: 3000);
      final oilRecord = _makeOilRecord(km: 0, date: DateTime.utc(2024, 1, 1));
      const override = IntervalOverride(
        id: 1,
        vehicleId: 1,
        maintenanceTypeId: 1, // oil_change
        intervalKm: 5000,
        intervalMonths: 6,
      );

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oilRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [override],
        intervalData: _intervalData,
      );

      // Con override 5000 km: nextDueKm = 0 + 5000 = 5000
      expect(statuses.first.nextDueKm, equals(5000));
    });

    test('sin override usa el intervalo por defecto', () {
      final vehicle = _makeVehicle(currentKm: 3000);
      final oilRecord = _makeOilRecord(km: 0, date: DateTime.utc(2024, 1, 1));

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oilRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [], // sin override
        intervalData: _intervalData,
      );

      expect(statuses.first.nextDueKm, equals(10000)); // default
    });
  });

  group('Scenario: isOverdue when date and km exceeded', () {
    // GIVEN nextDueDate in past AND currentKm > nextDueKm
    // THEN isOverdue = true
    test('isOverdue=true cuando km y fecha están vencidos', () {
      final vehicle = _makeVehicle(currentKm: 50000);
      // Record del 2020 — fecha MUY vieja, km bajo → vencido por ambas
      final oldRecord = _makeOilRecord(km: 10000, date: DateTime.utc(2020, 1, 1));

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oldRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses.first.isOverdue, isTrue);
    });

    test('isOverdue=false cuando está dentro del intervalo', () {
      // currentKm = 32000, last service at 30000, interval 10000 → nextDue = 40000
      // Fecha MUY reciente → no vencido por fecha tampoco
      final vehicle = _makeVehicle(currentKm: 32000);
      final recentRecord = _makeOilRecord(
        km: 30000,
        date: DateTime.now().toUtc().subtract(const Duration(days: 10)),
      );

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [recentRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses.first.isOverdue, isFalse);
    });
  });

  group('Edge cases', () {
    test('usa el record más reciente cuando hay múltiples para el mismo tipo', () {
      final vehicle = _makeVehicle(currentKm: 45000);
      final oldRecord = _makeOilRecord(km: 20000, date: DateTime.utc(2023, 1, 1));
      final newRecord = ServiceRecord(
        id: 2,
        vehicleId: 1,
        maintenanceTypeId: 1,
        serviceDate: DateTime.utc(2025, 6, 1),
        kmAtService: 40000,
      );

      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [oldRecord, newRecord],
        maintenanceTypes: [_oilChangeType],
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      // Debe usar el record nuevo (40000 km) → nextDueKm = 50000
      expect(statuses.first.lastServiceKm, equals(40000));
      expect(statuses.first.nextDueKm, equals(50000));
    });

    test('retorna lista vacía si no hay tipos de mantenimiento', () {
      final vehicle = _makeVehicle();
      final statuses = service.computeAll(
        vehicle: vehicle,
        serviceRecords: [],
        maintenanceTypes: [], // sin tipos
        intervalOverrides: [],
        intervalData: _intervalData,
      );

      expect(statuses, isEmpty);
    });
  });
}
