import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/interval_data_provider.dart';
import '../../../domain/models/maintenance_status.dart';
import '../../../domain/services/interval_service.dart';
import '../../../domain/services/maintenance_calculator.dart';
import '../../../domain/services/maintenance_status_service.dart';
import '../../vehicles/providers/vehicle_providers.dart';
import 'maintenance_type_providers.dart';
import 'service_record_providers.dart';

part 'maintenance_status_provider.g.dart';

/// Calcula el estado de mantenimiento para un vehículo combinando:
/// - Datos del vehículo (vehicleByIdProvider)
/// - Registros de service (serviceRecordsByVehicleProvider — stream)
/// - Tipos de mantenimiento (maintenanceTypesProvider — stream)
/// - Overrides de intervalo (intervalOverridesByVehicleProvider)
/// - Datos del JSON de intervalos (intervalDataProvider)
///
/// Se recalcula automáticamente cuando cualquiera de sus fuentes cambia.
@riverpod
Future<List<MaintenanceStatus>> maintenanceStatus(
  MaintenanceStatusRef ref,
  int vehicleId,
) async {
  final vehicle = await ref.watch(vehicleByIdProvider(vehicleId).future);
  if (vehicle == null) return [];

  final serviceRecords =
      await ref.watch(serviceRecordsByVehicleProvider(vehicleId).future);
  final maintenanceTypes =
      await ref.watch(maintenanceTypesProvider.future);
  final intervalOverrides =
      await ref.watch(intervalOverridesByVehicleProvider(vehicleId).future);
  final intervalData = await ref.watch(intervalDataProvider.future);

  final service = MaintenanceStatusService(
    intervalService: IntervalService(),
    calculator: MaintenanceCalculator(),
  );

  return service.computeAll(
    vehicle: vehicle,
    serviceRecords: serviceRecords,
    maintenanceTypes: maintenanceTypes,
    intervalOverrides: intervalOverrides,
    intervalData: intervalData,
  );
}
