import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/domain/models/maintenance_status.dart';
import 'package:auto_dashboard/domain/models/maintenance_type.dart';

void main() {
  const oilChangeType = MaintenanceType(
    id: 1,
    code: 'oil_change',
    nameEs: 'Cambio de aceite',
    defaultIntervalKm: 10000,
    defaultIntervalMonths: 12,
  );

  group('MaintenanceStatus — constructor y campos', () {
    test('neverServiced: sin fechas ni km, isOverdue puede ser true', () {
      const status = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: true,
        neverServiced: true,
      );

      expect(status.type, equals(oilChangeType));
      expect(status.isOverdue, isTrue);
      expect(status.neverServiced, isTrue);
      expect(status.lastServiceDate, isNull);
      expect(status.lastServiceKm, isNull);
      expect(status.nextDueDate, isNull);
      expect(status.nextDueKm, isNull);
      expect(status.daysUntilDue, isNull);
      expect(status.kmUntilDue, isNull);
    });

    test('con service previo: todos los campos presentes', () {
      final lastDate = DateTime.utc(2025, 1, 1);
      final nextDate = DateTime.utc(2026, 1, 1);

      final status = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: false,
        neverServiced: false,
        lastServiceDate: lastDate,
        lastServiceKm: 30000,
        nextDueDate: nextDate,
        nextDueKm: 40000,
        daysUntilDue: 245,
        kmUntilDue: 5000,
      );

      expect(status.lastServiceDate, equals(lastDate));
      expect(status.lastServiceKm, equals(30000));
      expect(status.nextDueKm, equals(40000));
      expect(status.daysUntilDue, equals(245));
      expect(status.kmUntilDue, equals(5000));
      expect(status.isOverdue, isFalse);
    });

    test('daysUntilDue negativo expresa vencido por días', () {
      const status = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: true,
        neverServiced: false,
        daysUntilDue: -30,
        kmUntilDue: -500,
      );

      expect(status.daysUntilDue, equals(-30));
      expect(status.kmUntilDue, equals(-500));
      expect(status.isOverdue, isTrue);
    });
  });

  group('MaintenanceStatus — igualdad Freezed', () {
    test('dos instancias con los mismos campos son iguales', () {
      const s1 = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: false,
        neverServiced: true,
      );
      const s2 = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: false,
        neverServiced: true,
      );

      expect(s1, equals(s2));
    });

    test('instancias con isOverdue distinto NO son iguales', () {
      const s1 = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: false,
        neverServiced: true,
      );
      const s2 = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: true,
        neverServiced: true,
      );

      expect(s1, isNot(equals(s2)));
    });
  });

  group('MaintenanceStatus — copyWith', () {
    test('copyWith reemplaza sólo los campos indicados', () {
      const original = MaintenanceStatus(
        type: oilChangeType,
        isOverdue: false,
        neverServiced: true,
      );

      final updated = original.copyWith(isOverdue: true);

      expect(updated.isOverdue, isTrue);
      expect(updated.neverServiced, isTrue); // sin cambios
      expect(updated.type, equals(oilChangeType)); // sin cambios
    });
  });
}
