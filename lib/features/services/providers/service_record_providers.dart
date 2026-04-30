import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../domain/models/service_record.dart';

part 'service_record_providers.g.dart';

/// Stream de registros de service para un vehículo — ordenados más-reciente-primero.
/// Se actualiza automáticamente cuando la DB cambia (via Drift watchByVehicleId).
@riverpod
Stream<List<ServiceRecord>> serviceRecordsByVehicle(
  ServiceRecordsByVehicleRef ref,
  int vehicleId,
) {
  return ref
      .watch(serviceRecordDaoProvider)
      .watchByVehicleId(vehicleId)
      .map((records) {
    final sorted = List<ServiceRecord>.from(records)
      ..sort((a, b) => b.serviceDate.compareTo(a.serviceDate));
    return sorted;
  });
}

/// Deriva un registro individual del stream de registros.
/// Retorna null si el registro no se encuentra (fue eliminado).
@riverpod
Future<ServiceRecord?> serviceRecordById(
  ServiceRecordByIdRef ref,
  int vehicleId,
  int recordId,
) async {
  final records =
      await ref.watch(serviceRecordsByVehicleProvider(vehicleId).future);
  try {
    return records.firstWhere((r) => r.id == recordId);
  } catch (_) {
    return null;
  }
}
