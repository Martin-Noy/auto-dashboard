import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/domain/models/service_record.dart';
import 'package:auto_dashboard/features/services/widgets/recent_services_card.dart';

ServiceRecord _makeRecord(int id, int km, String typeLabel) => ServiceRecord(
      id: id,
      vehicleId: 1,
      maintenanceTypeId: 1,
      serviceDate: DateTime.utc(2025, id, 1),
      kmAtService: km,
    );

Widget _wrap(Widget child) {
  return MaterialApp(home: Scaffold(body: child));
}

void main() {
  group('RecentServicesCard — lista con registros', () {
    testWidgets('muestra exactamente 3 tiles cuando se pasan 5 registros',
        (tester) async {
      final records = [
        _makeRecord(1, 10000, 'Aceite'),
        _makeRecord(2, 20000, 'Bujías'),
        _makeRecord(3, 30000, 'Filtro'),
        _makeRecord(4, 40000, 'Correa'),
        _makeRecord(5, 50000, 'Frenos'),
      ];

      await tester.pumpWidget(
        _wrap(
          RecentServicesCard(
            records: records,
            typeLabelFor: (r) => 'Tipo ${r.id}',
            onVerTodoTap: () {},
          ),
        ),
      );

      // 3 tiles visibles, el link "Ver todo" también
      expect(find.text('Tipo 1'), findsOneWidget);
      expect(find.text('Tipo 2'), findsOneWidget);
      expect(find.text('Tipo 3'), findsOneWidget);
      expect(find.text('Tipo 4'), findsNothing);
      expect(find.text('Tipo 5'), findsNothing);
    });

    testWidgets('"Ver todo" es visible cuando hay registros', (tester) async {
      final records = [_makeRecord(1, 10000, 'Aceite')];

      await tester.pumpWidget(
        _wrap(
          RecentServicesCard(
            records: records,
            typeLabelFor: (r) => 'Tipo ${r.id}',
            onVerTodoTap: () {},
          ),
        ),
      );

      expect(find.text('Ver todo'), findsOneWidget);
    });

    testWidgets('onVerTodoTap se llama al tocar "Ver todo"', (tester) async {
      var tapped = false;
      final records = [_makeRecord(1, 10000, 'Aceite')];

      await tester.pumpWidget(
        _wrap(
          RecentServicesCard(
            records: records,
            typeLabelFor: (r) => 'Tipo ${r.id}',
            onVerTodoTap: () => tapped = true,
          ),
        ),
      );

      await tester.tap(find.text('Ver todo'));
      expect(tapped, isTrue);
    });
  });

  group('RecentServicesCard — lista vacía', () {
    testWidgets('muestra estado vacío cuando no hay registros', (tester) async {
      await tester.pumpWidget(
        _wrap(
          RecentServicesCard(
            records: [],
            typeLabelFor: (_) => '',
            onVerTodoTap: () {},
          ),
        ),
      );

      expect(find.text('Sin servicios recientes'), findsOneWidget);
    });

    testWidgets('"Ver todo" es visible incluso con lista vacía', (tester) async {
      await tester.pumpWidget(
        _wrap(
          RecentServicesCard(
            records: [],
            typeLabelFor: (_) => '',
            onVerTodoTap: () {},
          ),
        ),
      );

      expect(find.text('Ver todo'), findsOneWidget);
    });
  });
}
