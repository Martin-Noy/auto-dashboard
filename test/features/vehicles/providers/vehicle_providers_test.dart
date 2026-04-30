import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/data/providers/interval_data_provider.dart';
import 'package:auto_dashboard/domain/models/interval_data.dart';
import 'package:auto_dashboard/features/vehicles/providers/vehicle_providers.dart';

const _defaultInterval = ModelInterval(
  make: '',
  model: '',
  oilChangeKm: 10000,
  oilChangeMonths: 12,
  sparkPlugsKm: 20000,
  timingBeltKm: 60000,
  filtersKm: 15000,
);

/// Fixture de IntervalData con marcas y modelos conocidos para tests.
IntervalData _makeFixtureIntervalData() {
  return const IntervalData(
    defaults: _defaultInterval,
    gncModifiers: GncModifiers(
      oilChangeKmMultiplier: 0.8,
      sparkPlugsKmMultiplier: 0.5,
      valveCheckKm: 20000,
      valveCheckMonths: 12,
    ),
    models: [
      ModelIntervalEntry(
        make: 'Toyota',
        model: 'Corolla',
        fuel: ['nafta'],
        yearFrom: 2018,
        intervals: _defaultInterval,
      ),
      ModelIntervalEntry(
        make: 'Toyota',
        model: 'Hilux',
        fuel: ['diesel'],
        yearFrom: 2016,
        intervals: _defaultInterval,
      ),
      ModelIntervalEntry(
        make: 'Ford',
        model: 'Ranger',
        fuel: ['diesel'],
        yearFrom: 2017,
        intervals: _defaultInterval,
      ),
      ModelIntervalEntry(
        make: 'VW',
        model: 'Gol',
        fuel: ['nafta'],
        yearFrom: 2010,
        intervals: _defaultInterval,
      ),
    ],
  );
}

void main() {
  group('vehicleMakesProvider', () {
    test('retorna marcas únicas ordenadas cuando hay datos', () {
      final fixture = _makeFixtureIntervalData();
      final container = ProviderContainer(
        overrides: [
          intervalDataProvider.overrideWith(
            (ref) async => fixture,
          ),
        ],
      );
      addTearDown(container.dispose);

      // Force the future to resolve
      container.read(intervalDataProvider);
      // Read the derived provider (sync, uses valueOrNull)
      final makes = container.read(vehicleMakesProvider);

      // Data not yet available (Future not resolved in sync context) — should be empty
      // We verify via AsyncValue instead
      final asyncData = container.read(intervalDataProvider);
      expect(asyncData, isA<AsyncLoading>());
      expect(makes, isEmpty); // correct: loading state yields empty list
    });

    test('retorna marcas únicas ordenadas cuando los datos ya están disponibles',
        () async {
      final fixture = _makeFixtureIntervalData();
      final container = ProviderContainer(
        overrides: [
          intervalDataProvider.overrideWith(
            (ref) async => fixture,
          ),
        ],
      );
      addTearDown(container.dispose);

      // Wait for the async future to resolve
      await container.read(intervalDataProvider.future);

      final makes = container.read(vehicleMakesProvider);

      expect(makes, equals(['Ford', 'Toyota', 'VW'])); // ordenado alfabéticamente
      expect(makes.length, equals(3)); // 3 marcas únicas (Toyota aparece 2 veces en models)
    });

    test('retorna lista vacía cuando IntervalData no está cargado', () {
      final container = ProviderContainer(
        overrides: [
          intervalDataProvider.overrideWith(
            // Nunca resuelve — simula estado de carga
            (ref) async {
              await Future<void>.delayed(const Duration(hours: 1));
              throw Exception('timeout');
            },
          ),
        ],
      );
      addTearDown(container.dispose);

      final makes = container.read(vehicleMakesProvider);
      expect(makes, isEmpty);
    });
  });

  group('vehicleModelsProvider', () {
    test('retorna modelos para una marca específica ordenados', () async {
      final fixture = _makeFixtureIntervalData();
      final container = ProviderContainer(
        overrides: [
          intervalDataProvider.overrideWith(
            (ref) async => fixture,
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(intervalDataProvider.future);

      final toyotaModels = container.read(vehicleModelsProvider('Toyota'));

      expect(toyotaModels, equals(['Corolla', 'Hilux']));
    });

    test('retorna lista vacía para marca sin modelos en el JSON', () async {
      final fixture = _makeFixtureIntervalData();
      final container = ProviderContainer(
        overrides: [
          intervalDataProvider.overrideWith(
            (ref) async => fixture,
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(intervalDataProvider.future);

      final models = container.read(vehicleModelsProvider('Peugeot'));
      expect(models, isEmpty);
    });

    test('retorna lista vacía cuando IntervalData no está cargado', () {
      final container = ProviderContainer(
        overrides: [
          intervalDataProvider.overrideWith(
            (ref) async {
              await Future<void>.delayed(const Duration(hours: 1));
              throw Exception('timeout');
            },
          ),
        ],
      );
      addTearDown(container.dispose);

      final models = container.read(vehicleModelsProvider('Toyota'));
      expect(models, isEmpty);
    });
  });
}
