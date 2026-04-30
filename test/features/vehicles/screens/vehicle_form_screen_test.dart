import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/features/vehicles/screens/vehicle_form_screen.dart';

/// Helper para construir VehicleFormBody con defaults razonables.
Widget _buildFormBody({
  GlobalKey<FormState>? formKey,
  TextEditingController? makeController,
  TextEditingController? modelController,
  TextEditingController? yearController,
  TextEditingController? kmController,
  String? selectedFuelType,
  bool hasGnc = false,
  List<String> makes = const [],
  List<String> models = const [],
  bool isEditMode = false,
  void Function(String?)? onFuelTypeChanged,
  void Function(bool)? onGncChanged,
  VoidCallback? onMakeChanged,
  VoidCallback? onSubmit,
}) {
  return MaterialApp(
    home: Scaffold(
      body: VehicleFormBody(
        formKey: formKey ?? GlobalKey<FormState>(),
        makeController: makeController ?? TextEditingController(),
        modelController: modelController ?? TextEditingController(),
        yearController: yearController ?? TextEditingController(),
        kmController: kmController ?? TextEditingController(),
        selectedFuelType: selectedFuelType,
        hasGnc: hasGnc,
        makes: makes,
        models: models,
        isEditMode: isEditMode,
        onFuelTypeChanged: onFuelTypeChanged ?? (_) {},
        onGncChanged: onGncChanged ?? (_) {},
        onMakeChanged: onMakeChanged ?? () {},
        onSubmit: onSubmit ?? () {},
      ),
    ),
  );
}

void main() {
  group('VehicleFormBody - validación al enviar sin completar campos', () {
    testWidgets(
        'muestra error en campo marca cuando está vacío al enviar',
        (tester) async {
      var submitted = false;
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(
        _buildFormBody(
          formKey: formKey,
          onSubmit: () {
            formKey.currentState!.validate();
            submitted = true;
          },
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(find.text('Ingresá la marca'), findsOneWidget);
      expect(submitted, isTrue); // el callback sí se ejecutó
    });

    testWidgets('muestra error en campo modelo cuando está vacío al enviar',
        (tester) async {
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(
        _buildFormBody(
          formKey: formKey,
          onSubmit: () => formKey.currentState!.validate(),
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(find.text('Ingresá el modelo'), findsOneWidget);
    });

    testWidgets('muestra error en campo año cuando está vacío', (tester) async {
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(
        _buildFormBody(
          formKey: formKey,
          onSubmit: () => formKey.currentState!.validate(),
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(find.text('Ingresá el año'), findsOneWidget);
    });

    testWidgets('muestra error en combustible cuando no se seleccionó',
        (tester) async {
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(
        _buildFormBody(
          formKey: formKey,
          onSubmit: () => formKey.currentState!.validate(),
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(find.text('Seleccioná el tipo de combustible'), findsOneWidget);
    });

    testWidgets('muestra error en km cuando está vacío', (tester) async {
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(
        _buildFormBody(
          formKey: formKey,
          onSubmit: () => formKey.currentState!.validate(),
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      expect(find.text('Ingresá el kilometraje'), findsOneWidget);
    });
  });

  group('VehicleFormBody - validación del año', () {
    testWidgets('muestra error cuando el año está fuera del rango',
        (tester) async {
      final formKey = GlobalKey<FormState>();
      final yearController = TextEditingController(text: '1800');
      await tester.pumpWidget(
        _buildFormBody(
          formKey: formKey,
          yearController: yearController,
          onSubmit: () => formKey.currentState!.validate(),
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      // Debe mostrar error de rango (1950 a currentYear+1)
      expect(
        find.textContaining('El año debe estar entre 1950'),
        findsOneWidget,
      );
    });

    testWidgets('acepta año válido dentro del rango sin mostrar error',
        (tester) async {
      final formKey = GlobalKey<FormState>();
      final makeController = TextEditingController(text: 'Toyota');
      final modelController = TextEditingController(text: 'Corolla');
      final yearController = TextEditingController(text: '2020');
      final kmController = TextEditingController(text: '50000');
      await tester.pumpWidget(
        _buildFormBody(
          formKey: formKey,
          makeController: makeController,
          modelController: modelController,
          yearController: yearController,
          kmController: kmController,
          selectedFuelType: 'nafta',
          onSubmit: () => formKey.currentState!.validate(),
        ),
      );

      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      // No debe aparecer error de año
      expect(
        find.textContaining('El año debe estar entre'),
        findsNothing,
      );
    });
  });

  group('VehicleFormBody - visibilidad del toggle GNC', () {
    testWidgets(
        'GNC toggle NO es visible cuando fuelType es eléctrico',
        (tester) async {
      await tester.pumpWidget(
        _buildFormBody(selectedFuelType: 'eléctrico'),
      );

      expect(find.text('¿Tiene GNC?'), findsNothing);
    });

    testWidgets('GNC toggle NO es visible cuando fuelType es híbrido',
        (tester) async {
      await tester.pumpWidget(
        _buildFormBody(selectedFuelType: 'híbrido'),
      );

      expect(find.text('¿Tiene GNC?'), findsNothing);
    });

    testWidgets('GNC toggle ES visible cuando fuelType es nafta',
        (tester) async {
      await tester.pumpWidget(
        _buildFormBody(selectedFuelType: 'nafta'),
      );

      expect(find.text('¿Tiene GNC?'), findsOneWidget);
      expect(find.byType(SwitchListTile), findsOneWidget);
    });

    testWidgets('GNC toggle ES visible cuando fuelType es diesel',
        (tester) async {
      await tester.pumpWidget(
        _buildFormBody(selectedFuelType: 'diesel'),
      );

      expect(find.text('¿Tiene GNC?'), findsOneWidget);
      expect(find.byType(SwitchListTile), findsOneWidget);
    });
  });

  group('VehicleFormBody - modo edición', () {
    testWidgets('muestra texto "Editar vehículo" en modo edición',
        (tester) async {
      await tester.pumpWidget(
        _buildFormBody(isEditMode: true),
      );

      expect(find.text('Editar vehículo'), findsWidgets);
    });

    testWidgets('muestra texto "Agregar vehículo" en modo creación',
        (tester) async {
      await tester.pumpWidget(
        _buildFormBody(isEditMode: false),
      );

      expect(find.text('Agregar vehículo'), findsWidgets);
    });
  });
}
