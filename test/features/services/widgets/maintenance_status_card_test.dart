import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/domain/models/maintenance_status.dart';
import 'package:auto_dashboard/domain/models/maintenance_type.dart';
import 'package:auto_dashboard/features/services/widgets/maintenance_status_card.dart';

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

Widget _wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

void main() {
  group('MaintenanceStatusCard — tipo vencido', () {
    testWidgets('muestra el label del tipo vencido', (tester) async {
      const overdueStatus = MaintenanceStatus(
        type: _oilChangeType,
        isOverdue: true,
        neverServiced: false,
        daysUntilDue: -10,
        kmUntilDue: -500,
      );

      await tester.pumpWidget(
        _wrap(MaintenanceStatusCard(statuses: [overdueStatus])),
      );

      expect(find.text('Cambio de aceite'), findsOneWidget);
    });

    testWidgets('muestra chip rojo cuando isOverdue=true', (tester) async {
      const overdueStatus = MaintenanceStatus(
        type: _oilChangeType,
        isOverdue: true,
        neverServiced: false,
        daysUntilDue: -10,
        kmUntilDue: -500,
      );

      await tester.pumpWidget(
        _wrap(MaintenanceStatusCard(statuses: [overdueStatus])),
      );

      // Buscar el texto "Vencido" que indica el estado de overdue
      expect(find.text('Vencido'), findsOneWidget);
    });

    testWidgets('muestra "Al día" cuando isOverdue=false y neverServiced=false',
        (tester) async {
      final okStatus = MaintenanceStatus(
        type: _sparkPlugsType,
        isOverdue: false,
        neverServiced: false,
        nextDueKm: 45000,
        daysUntilDue: 120,
        kmUntilDue: 5000,
      );

      await tester.pumpWidget(
        _wrap(MaintenanceStatusCard(statuses: [okStatus])),
      );

      expect(find.text('Al día'), findsOneWidget);
      expect(find.text('Bujías'), findsOneWidget);
    });
  });

  group('MaintenanceStatusCard — lista mixta', () {
    testWidgets('muestra todos los tipos cuando hay múltiples statuses',
        (tester) async {
      const overdueStatus = MaintenanceStatus(
        type: _oilChangeType,
        isOverdue: true,
        neverServiced: false,
        daysUntilDue: -10,
        kmUntilDue: -500,
      );
      const okStatus = MaintenanceStatus(
        type: _sparkPlugsType,
        isOverdue: false,
        neverServiced: false,
        daysUntilDue: 200,
        kmUntilDue: 10000,
      );

      await tester.pumpWidget(
        _wrap(MaintenanceStatusCard(statuses: [overdueStatus, okStatus])),
      );

      expect(find.text('Cambio de aceite'), findsOneWidget);
      expect(find.text('Bujías'), findsOneWidget);
      expect(find.text('Vencido'), findsOneWidget);
      expect(find.text('Al día'), findsOneWidget);
    });

    testWidgets('muestra estado vacío cuando no hay statuses', (tester) async {
      await tester.pumpWidget(
        _wrap(const MaintenanceStatusCard(statuses: [])),
      );

      expect(find.text('Servicios pendientes'), findsOneWidget);
    });
  });

  group('MaintenanceStatusCard — neverServiced', () {
    testWidgets('muestra "Nunca realizado" para neverServiced=true',
        (tester) async {
      const neverStatus = MaintenanceStatus(
        type: _oilChangeType,
        isOverdue: true,
        neverServiced: true,
      );

      await tester.pumpWidget(
        _wrap(MaintenanceStatusCard(statuses: [neverStatus])),
      );

      expect(find.text('Nunca realizado'), findsOneWidget);
    });
  });
}
