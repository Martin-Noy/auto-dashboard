import 'dart:convert';

import '../models/interval_data.dart';

/// Servicio puro para parsear y consultar datos de intervalos de mantenimiento.
/// No tiene dependencias de Flutter — se puede testear con strings directamente.
class IntervalService {
  /// Parsea el JSON de intervalos y retorna el modelo tipado.
  IntervalData parse(String jsonString) {
    final Map<String, dynamic> json =
        jsonDecode(jsonString) as Map<String, dynamic>;

    final defaultsMap = json['default'] as Map<String, dynamic>;
    final defaults = ModelInterval(
      make: '',
      model: '',
      oilChangeKm: defaultsMap['oil_change_km'] as int,
      oilChangeMonths: defaultsMap['oil_change_months'] as int,
      sparkPlugsKm: (defaultsMap['spark_plugs_km'] ?? 40000) as int,
      timingBeltKm: (defaultsMap['timing_belt_km'] ?? 60000) as int,
      filtersKm: (defaultsMap['filter_air_km'] ?? 20000) as int,
      filterAirKm: (defaultsMap['filter_air_km'] ?? 20000) as int,
      filterFuelKm: (defaultsMap['filter_fuel_km'] ?? 40000) as int,
    );

    final modelsList = (json['models'] as List<dynamic>? ?? [])
        .map((e) => ModelIntervalEntry.fromJson(e as Map<String, dynamic>))
        .toList();

    final gncMap = json['gnc_modifiers'] as Map<String, dynamic>;
    final gncModifiers = GncModifiers(
      oilChangeKmMultiplier:
          (gncMap['oil_change_km_multiplier'] as num).toDouble(),
      sparkPlugsKmMultiplier:
          (gncMap['spark_plugs_km_multiplier'] as num).toDouble(),
      valveCheckKm: gncMap['valve_check_km'] as int,
      valveCheckMonths: gncMap['valve_check_months'] as int,
    );

    return IntervalData(
      defaults: defaults,
      models: modelsList,
      gncModifiers: gncModifiers,
    );
  }

  /// Busca el intervalo para el make/model dado.
  /// Si no existe, retorna el entry de defaults.
  ModelInterval findForVehicle(
    IntervalData data,
    String make,
    String model,
    int year,
  ) {
    final entry = data.models.where((e) {
      return e.make.toLowerCase() == make.toLowerCase() &&
          e.model.toLowerCase() == model.toLowerCase() &&
          year >= e.yearFrom;
    }).toList();

    if (entry.isEmpty) {
      return data.defaults;
    }

    // Si hay múltiples entradas, toma la más reciente que aplique
    entry.sort((a, b) => b.yearFrom.compareTo(a.yearFrom));
    return entry.first.intervals;
  }

  /// Aplica los modificadores GNC al intervalo base.
  /// oil_change_km × 0.7 redondeado hacia abajo al múltiplo de 500 más cercano.
  /// spark_plugs_km × 0.6
  ModelInterval applyGnc(ModelInterval base, GncModifiers modifiers) {
    final rawOil = base.oilChangeKm * modifiers.oilChangeKmMultiplier;
    final oilKm = _roundDownTo500(rawOil);

    final sparkKm =
        (base.sparkPlugsKm * modifiers.sparkPlugsKmMultiplier).floor();

    return base.copyWith(
      oilChangeKm: oilKm,
      sparkPlugsKm: sparkKm,
    );
  }

  int _roundDownTo500(double value) {
    return (value / 500).floor() * 500;
  }
}
