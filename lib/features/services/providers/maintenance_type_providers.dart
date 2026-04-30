import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../domain/models/interval_override.dart';
import '../../../domain/models/maintenance_type.dart';

part 'maintenance_type_providers.g.dart';

/// Stream de todos los tipos de mantenimiento activos.
/// Se actualiza automáticamente cuando la tabla cambia.
@riverpod
Stream<List<MaintenanceType>> maintenanceTypes(MaintenanceTypesRef ref) {
  return ref.watch(maintenanceTypeDaoProvider).watchAll();
}

/// Future con los overrides de intervalo para un vehículo dado.
@riverpod
Future<List<IntervalOverride>> intervalOverridesByVehicle(
  IntervalOverridesByVehicleRef ref,
  int vehicleId,
) {
  return ref.watch(intervalOverrideDaoProvider).getByVehicleId(vehicleId);
}
