import '../models/interval_data.dart';
import '../models/interval_override.dart';
import '../models/maintenance_status.dart';
import '../models/maintenance_type.dart';
import '../models/service_record.dart';
import '../models/vehicle.dart';
import 'interval_service.dart';
import 'maintenance_calculator.dart';

/// Servicio puro que calcula el estado de mantenimiento por tipo para un vehículo.
///
/// Constructor con dependencias inyectadas ([IntervalService], [MaintenanceCalculator]).
/// No tiene imports de Flutter — 100% testeable con Dart puro.
class MaintenanceStatusService {
  MaintenanceStatusService({
    required IntervalService intervalService,
    required MaintenanceCalculator calculator,
  })  : _intervalService = intervalService,
        _calculator = calculator;

  final IntervalService _intervalService;
  final MaintenanceCalculator _calculator;

  /// Calcula el estado de mantenimiento para cada [MaintenanceType] del vehículo.
  ///
  /// Parámetros:
  /// - [vehicle]: datos del vehículo (km actuales, GNC, createdAt como baseline).
  /// - [serviceRecords]: todos los registros de service del vehículo.
  /// - [maintenanceTypes]: tipos activos (uno por tipo de servicio).
  /// - [intervalOverrides]: overrides por vehículo-tipo (prioridad máxima).
  /// - [intervalData]: datos del JSON de intervalos (defaults + modelos).
  ///
  /// Retorna una [List<MaintenanceStatus>] — uno por tipo, en el mismo orden.
  List<MaintenanceStatus> computeAll({
    required Vehicle vehicle,
    required List<ServiceRecord> serviceRecords,
    required List<MaintenanceType> maintenanceTypes,
    required List<IntervalOverride> intervalOverrides,
    required IntervalData intervalData,
  }) {
    if (maintenanceTypes.isEmpty) return [];

    // Intervalo base del vehículo desde el JSON (usado para GNC)
    final vehicleInterval = _intervalService.findForVehicle(
      intervalData,
      vehicle.make,
      vehicle.model,
      vehicle.year,
    );

    // Intervalo con modificador GNC si aplica
    final effectiveVehicleInterval = vehicle.hasGnc
        ? _intervalService.applyGnc(vehicleInterval, intervalData.gncModifiers)
        : vehicleInterval;

    // Mapa de typeId → override para búsqueda rápida
    final overrideMap = {
      for (final o in intervalOverrides) o.maintenanceTypeId: o,
    };

    // Mapa de typeId → record más reciente
    final latestRecordMap = _buildLatestRecordMap(serviceRecords);

    return maintenanceTypes.map((type) {
      return _computeForType(
        vehicle: vehicle,
        type: type,
        latestRecord: latestRecordMap[type.id],
        override: overrideMap[type.id],
        effectiveVehicleInterval: effectiveVehicleInterval,
        intervalData: intervalData,
      );
    }).toList();
  }

  // ─── Internals ────────────────────────────────────────────────────────────────

  /// Retorna mapa de maintenanceTypeId → record más reciente (por serviceDate).
  Map<int, ServiceRecord> _buildLatestRecordMap(List<ServiceRecord> records) {
    final map = <int, ServiceRecord>{};
    for (final record in records) {
      final existing = map[record.maintenanceTypeId];
      if (existing == null ||
          record.serviceDate.isAfter(existing.serviceDate)) {
        map[record.maintenanceTypeId] = record;
      }
    }
    return map;
  }

  MaintenanceStatus _computeForType({
    required Vehicle vehicle,
    required MaintenanceType type,
    required ServiceRecord? latestRecord,
    required IntervalOverride? override,
    required ModelInterval effectiveVehicleInterval,
    required IntervalData intervalData,
  }) {
    // Determina km e meses de intervalo efectivos para este tipo.
    // Prioridad: override del vehículo > tipo-específico del modelo (GNC) > default del tipo
    final (intervalKm, intervalMonths) = _resolveInterval(
      type: type,
      override: override,
      effectiveVehicleInterval: effectiveVehicleInterval,
    );

    final neverServiced = latestRecord == null;

    if (neverServiced) {
      return _computeNoService(
        vehicle: vehicle,
        type: type,
        intervalKm: intervalKm,
        intervalMonths: intervalMonths,
      );
    }

    return _computeWithService(
      vehicle: vehicle,
      type: type,
      lastRecord: latestRecord,
      intervalKm: intervalKm,
      intervalMonths: intervalMonths,
    );
  }

  /// Resuelve los intervalos km/meses con la prioridad correcta.
  ///
  /// Prioridad: override del vehículo > modelo/GNC (para tipos que el JSON cubre) > default del tipo DB.
  (int, int) _resolveInterval({
    required MaintenanceType type,
    required IntervalOverride? override,
    required ModelInterval effectiveVehicleInterval,
  }) {
    // 1. Override del vehículo (máxima prioridad)
    if (override != null) {
      return (override.intervalKm, override.intervalMonths);
    }

    // 2. Intervalo específico del modelo desde el JSON (para tipos que el JSON cubre: oil_change, spark_plugs)
    final fromModel = _intervalFromModel(type.code, effectiveVehicleInterval);
    if (fromModel != null) {
      return fromModel;
    }

    // 3. Default del tipo (desde la DB — siempre disponible)
    return (type.defaultIntervalKm, type.defaultIntervalMonths);
  }

  /// Extrae km/meses del ModelInterval para los tipos que el JSON de intervalos cubre.
  /// Retorna null para tipos no cubiertos (se usa el default del tipo en su lugar).
  (int, int)? _intervalFromModel(String code, ModelInterval interval) {
    switch (code) {
      case 'oil_change':
        return (interval.oilChangeKm, interval.oilChangeMonths);
      case 'spark_plugs':
        return (interval.sparkPlugsKm, 48); // meses no en ModelInterval, usa default
      case 'timing_belt':
        return (interval.timingBeltKm, 60);
      case 'air_filter':
        return (interval.filterAirKm, 24);
      case 'fuel_filter':
        return (interval.filterFuelKm, 48);
      default:
        return null; // Para tipos como gnc_valves, vtv, brake_fluid, coolant → usa default DB
    }
  }

  MaintenanceStatus _computeNoService({
    required Vehicle vehicle,
    required MaintenanceType type,
    required int intervalKm,
    required int intervalMonths,
  }) {
    // Baseline: createdAt como fecha, 0 como km
    final baselineDate = vehicle.createdAt;
    const baselineKm = 0;

    final nextDueKm = baselineKm + intervalKm;
    final nextDueDate = baselineDate.add(Duration(days: intervalMonths * 30));

    final now = DateTime.now().toUtc();
    final overdueByDate = now.isAfter(nextDueDate);
    final overdueByKm = vehicle.currentKm >= nextDueKm;
    final isOverdue = overdueByDate || overdueByKm;

    final daysUntilDue = nextDueDate.difference(now).inDays;
    final kmUntilDue = nextDueKm - vehicle.currentKm;

    return MaintenanceStatus(
      type: type,
      isOverdue: isOverdue, // computed above (same logic as MaintenanceCalculator.isOverdue)
      neverServiced: true,
      nextDueDate: nextDueDate,
      nextDueKm: nextDueKm,
      daysUntilDue: daysUntilDue,
      kmUntilDue: kmUntilDue,
    );
  }

  MaintenanceStatus _computeWithService({
    required Vehicle vehicle,
    required MaintenanceType type,
    required ServiceRecord lastRecord,
    required int intervalKm,
    required int intervalMonths,
  }) {
    final nextDueKm = lastRecord.kmAtService + intervalKm;
    final nextDueDate =
        lastRecord.serviceDate.add(Duration(days: intervalMonths * 30));

    final now = DateTime.now().toUtc();
    final isOverdue = _calculator.isOverdue(
      lastService: lastRecord,
      intervalKm: intervalKm,
      intervalMonths: intervalMonths,
      currentKm: vehicle.currentKm,
    );

    final daysUntilDue = nextDueDate.difference(now).inDays;
    final kmUntilDue = nextDueKm - vehicle.currentKm;

    return MaintenanceStatus(
      type: type,
      isOverdue: isOverdue,
      neverServiced: false,
      lastServiceDate: lastRecord.serviceDate,
      lastServiceKm: lastRecord.kmAtService,
      nextDueDate: nextDueDate,
      nextDueKm: nextDueKm,
      daysUntilDue: daysUntilDue,
      kmUntilDue: kmUntilDue,
    );
  }
}
