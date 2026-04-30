import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../data/providers/interval_data_provider.dart';
import '../../../domain/models/vehicle.dart';

part 'vehicle_providers.g.dart';

/// Stream de todos los vehículos — se actualiza automáticamente cuando
/// la DB cambia (via Drift watchAll).
@riverpod
Stream<List<Vehicle>> vehicleList(VehicleListRef ref) {
  return ref.watch(vehicleDaoProvider).watchAll();
}

/// Future con un único vehículo por ID.
@riverpod
Future<Vehicle?> vehicleById(VehicleByIdRef ref, int id) {
  return ref.watch(vehicleDaoProvider).getById(id);
}

/// Marcas únicas ordenadas, derivadas del JSON de intervalos.
@riverpod
List<String> vehicleMakes(VehicleMakesRef ref) {
  final data = ref.watch(intervalDataProvider).valueOrNull;
  if (data == null) return [];
  return data.models.map((e) => e.make).toSet().toList()..sort();
}

/// Modelos para una marca dada, derivados del JSON de intervalos.
@riverpod
List<String> vehicleModels(VehicleModelsRef ref, String make) {
  final data = ref.watch(intervalDataProvider).valueOrNull;
  if (data == null) return [];
  return data.models
      .where((e) => e.make == make)
      .map((e) => e.model)
      .toSet()
      .toList()
    ..sort();
}
