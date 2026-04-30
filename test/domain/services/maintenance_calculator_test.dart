import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/domain/models/service_record.dart';
import 'package:auto_dashboard/domain/services/maintenance_calculator.dart';

void main() {
  late MaintenanceCalculator calculator;

  setUp(() {
    calculator = MaintenanceCalculator();
  });

  // Service record reciente — hace 30 días, para tests de "no vencido"
  ServiceRecord makeRecentRecord({int kmAtService = 10000}) => ServiceRecord(
        id: 1,
        vehicleId: 1,
        maintenanceTypeId: 1,
        serviceDate: DateTime.now().toUtc().subtract(const Duration(days: 30)),
        kmAtService: kmAtService,
      );

  // Service record antiguo — hace más de 12 meses, para tests de "vencido por fecha"
  ServiceRecord makeOldRecord({int kmAtService = 10000}) => ServiceRecord(
        id: 2,
        vehicleId: 1,
        maintenanceTypeId: 1,
        serviceDate: DateTime.utc(2020, 1, 1),
        kmAtService: kmAtService,
      );

  group('MaintenanceCalculator.isOverdue', () {
    test('no está vencido cuando km no superó el intervalo', () {
      final result = calculator.isOverdue(
        lastService: makeRecentRecord(kmAtService: 10000),
        intervalKm: 10000,
        intervalMonths: 12,
        currentKm: 15000, // 5000 km recorridos, intervalo 10000
      );

      expect(result, isFalse);
    });

    test('está vencido cuando currentKm supera kmAtService + intervalKm', () {
      final result = calculator.isOverdue(
        lastService: makeRecentRecord(kmAtService: 10000),
        intervalKm: 10000,
        intervalMonths: 12,
        currentKm: 21000, // 11000 km recorridos, intervalo 10000
      );

      expect(result, isTrue);
    });

    test('está vencido cuando la fecha superó el intervalo', () {
      final result = calculator.isOverdue(
        lastService: makeOldRecord(kmAtService: 10000),
        intervalKm: 10000,
        intervalMonths: 12,
        currentKm: 11000, // Dentro del rango km, pero fecha vencida
      );

      expect(result, isTrue);
    });

    test('GNC multiplier reduce el umbral efectivo — vencido', () {
      // Con GNC: 10000 * 0.7 = 7000 km efectivos
      final result = calculator.isOverdue(
        lastService: makeRecentRecord(kmAtService: 10000),
        intervalKm: 10000,
        intervalMonths: 12,
        currentKm: 17500, // 7500 km recorridos, umbral GNC 7000
        hasGnc: true,
        gncMultiplier: 0.7,
      );

      expect(result, isTrue);
    });

    test('GNC no vencido si km está dentro del umbral reducido', () {
      // Con GNC: 10000 * 0.7 = 7000 km efectivos
      final result = calculator.isOverdue(
        lastService: makeRecentRecord(kmAtService: 10000),
        intervalKm: 10000,
        intervalMonths: 12,
        currentKm: 15000, // 5000 km recorridos, umbral GNC 7000
        hasGnc: true,
        gncMultiplier: 0.7,
      );

      expect(result, isFalse);
    });
  });

  group('MaintenanceCalculator.nextServiceDate', () {
    test('retorna fecha futura si no está vencido', () {
      final result = calculator.nextServiceDate(
        lastService: makeRecentRecord(kmAtService: 45000),
        intervalKm: 10000,
        intervalMonths: 12,
        currentKm: 46000,
      );

      expect(result, isNotNull);
      expect(result!.isAfter(DateTime.now().toUtc()), isTrue);
    });

    test('retorna fecha no nula si ya está vencido', () {
      final result = calculator.nextServiceDate(
        lastService: makeOldRecord(kmAtService: 10000),
        intervalKm: 10000,
        intervalMonths: 12,
        currentKm: 21000,
      );

      expect(result, isNotNull);
    });
  });
}
