import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../domain/models/service_record.dart';

part 'service_record_mutation_provider.g.dart';

/// Notifier para mutaciones CRUD de registros de service.
/// Estado == void porque los reads se hacen via stream (serviceRecordsByVehicleProvider).
@riverpod
class ServiceRecordMutation extends _$ServiceRecordMutation {
  @override
  FutureOr<void> build() {}

  Future<void> add(ServiceRecord record) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRecordDaoProvider).insert(record);
    });
  }

  Future<void> updateRecord(ServiceRecord record) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRecordDaoProvider).updateRecord(record);
    });
  }

  Future<void> delete(int id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRecordDaoProvider).deleteById(id);
    });
  }
}
