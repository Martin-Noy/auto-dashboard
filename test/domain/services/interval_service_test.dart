import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/domain/services/interval_service.dart';

void main() {
  late IntervalService service;

  setUp(() {
    service = IntervalService();
  });

  group('IntervalService.parse', () {
    test('parsea JSON válido y retorna IntervalData', () {
      final json = jsonEncode({
        'default': {
          'oil_change_km': 10000,
          'oil_change_months': 12,
          'filter_air_km': 20000,
          'filter_fuel_km': 40000,
          'spark_plugs_km': 40000,
          'timing_belt_km': 60000,
        },
        'models': [],
        'gnc_modifiers': {
          'oil_change_km_multiplier': 0.7,
          'spark_plugs_km_multiplier': 0.6,
          'valve_check_km': 50000,
          'valve_check_months': 12,
        },
      });

      final result = service.parse(json);

      expect(result.defaults.oilChangeKm, equals(10000));
      expect(result.defaults.oilChangeMonths, equals(12));
      expect(result.gncModifiers.oilChangeKmMultiplier, equals(0.7));
    });

    test('no lanza excepción con lista de models vacía', () {
      final json = jsonEncode({
        'default': {
          'oil_change_km': 10000,
          'oil_change_months': 12,
          'filter_air_km': 20000,
          'filter_fuel_km': 40000,
          'spark_plugs_km': 40000,
          'timing_belt_km': 60000,
        },
        'models': [],
        'gnc_modifiers': {
          'oil_change_km_multiplier': 0.7,
          'spark_plugs_km_multiplier': 0.6,
          'valve_check_km': 50000,
          'valve_check_months': 12,
        },
      });

      expect(() => service.parse(json), returnsNormally);
    });
  });

  group('IntervalService.findForVehicle', () {
    late String validJson;

    setUp(() {
      validJson = jsonEncode({
        'default': {
          'oil_change_km': 10000,
          'oil_change_months': 12,
          'filter_air_km': 20000,
          'filter_fuel_km': 40000,
          'spark_plugs_km': 40000,
          'timing_belt_km': 60000,
        },
        'models': [
          {
            'make': 'Volkswagen',
            'model': 'Gol',
            'fuel': ['nafta'],
            'year_from': 2013,
            'intervals': {
              'make': 'Volkswagen',
              'model': 'Gol',
              'oil_change_km': 15000,
              'oil_change_months': 12,
              'filter_air_km': 30000,
              'filter_fuel_km': 60000,
              'spark_plugs_km': 30000,
              'timing_belt_km': 60000,
              'filters_km': 30000,
            },
          },
        ],
        'gnc_modifiers': {
          'oil_change_km_multiplier': 0.7,
          'spark_plugs_km_multiplier': 0.6,
          'valve_check_km': 50000,
          'valve_check_months': 12,
        },
      });
    });

    test('retorna intervalo correcto para modelo conocido', () {
      final data = service.parse(validJson);
      final result = service.findForVehicle(data, 'Volkswagen', 'Gol', 2020);

      expect(result.oilChangeKm, equals(15000));
    });

    test('retorna default para modelo desconocido', () {
      final data = service.parse(validJson);
      final result =
          service.findForVehicle(data, 'Marca', 'ModeloDesconocido', 2020);

      expect(result.oilChangeKm, equals(10000));
    });
  });

  group('IntervalService.applyGnc', () {
    test('aplica multiplicador de aceite 0.7 redondeando a 500', () {
      final json = jsonEncode({
        'default': {
          'oil_change_km': 10000,
          'oil_change_months': 12,
          'filter_air_km': 20000,
          'filter_fuel_km': 40000,
          'spark_plugs_km': 40000,
          'timing_belt_km': 60000,
        },
        'models': [],
        'gnc_modifiers': {
          'oil_change_km_multiplier': 0.7,
          'spark_plugs_km_multiplier': 0.6,
          'valve_check_km': 50000,
          'valve_check_months': 12,
        },
      });

      final data = service.parse(json);
      final base = data.defaults;
      final result = service.applyGnc(base, data.gncModifiers);

      // 10000 * 0.7 = 7000 → ya es múltiplo de 500
      expect(result.oilChangeKm, equals(7000));
    });

    test('aplica multiplicador de bujías 0.6', () {
      final json = jsonEncode({
        'default': {
          'oil_change_km': 10000,
          'oil_change_months': 12,
          'filter_air_km': 20000,
          'filter_fuel_km': 40000,
          'spark_plugs_km': 40000,
          'timing_belt_km': 60000,
        },
        'models': [],
        'gnc_modifiers': {
          'oil_change_km_multiplier': 0.7,
          'spark_plugs_km_multiplier': 0.6,
          'valve_check_km': 50000,
          'valve_check_months': 12,
        },
      });

      final data = service.parse(json);
      final base = data.defaults;
      final result = service.applyGnc(base, data.gncModifiers);

      // 40000 * 0.6 = 24000
      expect(result.sparkPlugsKm, equals(24000));
    });

    test('redondea hacia abajo al múltiplo de 500 más cercano', () {
      final json = jsonEncode({
        'default': {
          'oil_change_km': 15000,
          'oil_change_months': 12,
          'filter_air_km': 20000,
          'filter_fuel_km': 40000,
          'spark_plugs_km': 40000,
          'timing_belt_km': 60000,
        },
        'models': [],
        'gnc_modifiers': {
          'oil_change_km_multiplier': 0.7,
          'spark_plugs_km_multiplier': 0.6,
          'valve_check_km': 50000,
          'valve_check_months': 12,
        },
      });

      final data = service.parse(json);
      final base = data.defaults;
      final result = service.applyGnc(base, data.gncModifiers);

      // 15000 * 0.7 = 10500 → redondeado hacia abajo a 10500 (es múltiplo de 500)
      expect(result.oilChangeKm, equals(10500));
    });
  });
}
