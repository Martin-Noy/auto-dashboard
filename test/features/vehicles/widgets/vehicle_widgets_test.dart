import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/features/vehicles/widgets/vehicle_card.dart';
import 'package:auto_dashboard/features/vehicles/widgets/empty_state.dart';
import 'package:auto_dashboard/features/vehicles/widgets/km_update_sheet.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(body: child),
  );
}

final _testVehicle = Vehicle(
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

void main() {
  group('VehicleCard', () {
    testWidgets('muestra make, model, year y km del vehículo', (tester) async {
      await tester.pumpWidget(
        _wrap(VehicleCard(
          vehicle: _testVehicle,
          onTap: () {},
          onKmUpdate: () {},
        )),
      );

      expect(find.text('Toyota Corolla'), findsOneWidget);
      expect(find.text('2020 · 50000 km'), findsOneWidget);
    });

    testWidgets('llama onTap cuando se toca el texto del vehículo',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(VehicleCard(
          vehicle: _testVehicle,
          onTap: () => tapped = true,
          onKmUpdate: () {},
        )),
      );

      // Tap sobre el texto del título para activar el InkWell de la card
      await tester.tap(find.text('Toyota Corolla'));
      expect(tapped, isTrue);
    });

    testWidgets('llama onKmUpdate cuando se toca el ícono de velocímetro',
        (tester) async {
      var kmUpdated = false;
      await tester.pumpWidget(
        _wrap(VehicleCard(
          vehicle: _testVehicle,
          onTap: () {},
          onKmUpdate: () => kmUpdated = true,
        )),
      );

      await tester.tap(find.byIcon(Icons.speed));
      expect(kmUpdated, isTrue);
    });

    testWidgets('muestra datos de un segundo vehículo correctamente',
        (tester) async {
      final anotherVehicle = _testVehicle.copyWith(
        make: 'Ford',
        model: 'Ranger',
        year: 2019,
        currentKm: 80000,
      );

      await tester.pumpWidget(
        _wrap(VehicleCard(
          vehicle: anotherVehicle,
          onTap: () {},
          onKmUpdate: () {},
        )),
      );

      expect(find.text('Ford Ranger'), findsOneWidget);
      expect(find.text('2019 · 80000 km'), findsOneWidget);
    });
  });

  group('VehicleEmptyState', () {
    testWidgets('muestra mensaje de estado vacío', (tester) async {
      await tester.pumpWidget(
        _wrap(VehicleEmptyState(onAddVehicle: () {})),
      );

      expect(find.text('Todavía no tenés vehículos'), findsOneWidget);
    });

    testWidgets('muestra botón CTA para agregar vehículo', (tester) async {
      await tester.pumpWidget(
        _wrap(VehicleEmptyState(onAddVehicle: () {})),
      );

      expect(find.text('Agregar vehículo'), findsOneWidget);
      expect(find.byType(FilledButton), findsOneWidget);
    });

    testWidgets('llama onAddVehicle cuando se toca el CTA', (tester) async {
      var called = false;
      await tester.pumpWidget(
        _wrap(VehicleEmptyState(onAddVehicle: () => called = true)),
      );

      await tester.tap(find.byType(FilledButton));
      expect(called, isTrue);
    });
  });

  group('KmUpdateSheet', () {
    Future<void> pumpSheet(
      WidgetTester tester, {
      required int currentKm,
      void Function(int)? onConfirm,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: KmUpdateSheet(
              currentKm: currentKm,
              onConfirm: onConfirm ?? (_) {},
            ),
          ),
        ),
      );
    }

    testWidgets('muestra el km actual como referencia', (tester) async {
      await pumpSheet(tester, currentKm: 50000);

      expect(find.text('Km actual: 50000'), findsOneWidget);
    });

    testWidgets('permite confirmar con km mayor al actual', (tester) async {
      int? confirmedKm;
      await pumpSheet(
        tester,
        currentKm: 50000,
        onConfirm: (km) => confirmedKm = km,
      );

      await tester.enterText(find.byType(TextFormField), '60000');
      await tester.tap(find.text('Confirmar'));
      await tester.pump();

      expect(confirmedKm, equals(60000));
    });

    testWidgets('bloquea confirmación cuando el km nuevo es menor al actual',
        (tester) async {
      int? confirmedKm;
      await pumpSheet(
        tester,
        currentKm: 50000,
        onConfirm: (km) => confirmedKm = km,
      );

      await tester.enterText(find.byType(TextFormField), '40000');
      await tester.tap(find.text('Confirmar'));
      await tester.pump();

      // El callback no debe llamarse cuando el km es inválido
      expect(confirmedKm, isNull);
      // Debe mostrar error de validación
      expect(
        find.text('El km no puede ser menor al actual (50000)'),
        findsOneWidget,
      );
    });

    testWidgets('bloquea confirmación cuando el campo está vacío', (tester) async {
      int? confirmedKm;
      await pumpSheet(
        tester,
        currentKm: 50000,
        onConfirm: (km) => confirmedKm = km,
      );

      await tester.tap(find.text('Confirmar'));
      await tester.pump();

      expect(confirmedKm, isNull);
      expect(find.text('Ingresá el kilometraje'), findsOneWidget);
    });
  });
}
