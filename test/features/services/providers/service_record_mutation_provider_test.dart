import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/data/db/app_database.dart';
import 'package:auto_dashboard/data/providers/dao_providers.dart';
import 'package:auto_dashboard/domain/models/service_record.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/features/services/providers/service_record_mutation_provider.dart';

import '../../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  Future<int> insertVehicle() async {
    final now = DateTime.now().toUtc();
    return db.vehicleDao.insert(
      Vehicle(
        id: 0,
        make: 'Toyota',
        model: 'Corolla',
        year: 2020,
        fuelType: 'nafta',
        hasGnc: false,
        currentKm: 50000,
        lastKmUpdateAt: now,
        createdAt: now,
      ),
    );
  }

  Future<ServiceRecord> makeRecord(int vehicleId, {int km = 30000}) =>
      Future.value(ServiceRecord(
        id: 0,
        vehicleId: vehicleId,
        maintenanceTypeId: 1,
        serviceDate: DateTime.utc(2025, 1, 1),
        kmAtService: km,
      ));

  setUp(() async {
    db = await openTestDatabase();
    container = ProviderContainer(
      overrides: [
        serviceRecordDaoProvider.overrideWithValue(db.serviceRecordDao),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  group('ServiceRecordMutation.add', () {
    test('inserta el registro en la DB', () async {
      final vehicleId = await insertVehicle();
      final record = await makeRecord(vehicleId);
      final notifier = container.read(serviceRecordMutationProvider.notifier);

      await notifier.add(record);

      final all = await db.serviceRecordDao.getByVehicleId(vehicleId);
      expect(all.length, equals(1));
      expect(all.first.kmAtService, equals(30000));
      expect(all.first.vehicleId, equals(vehicleId));
    });

    test('inserta múltiples registros independientemente', () async {
      final vehicleId = await insertVehicle();
      final notifier = container.read(serviceRecordMutationProvider.notifier);

      await notifier.add(await makeRecord(vehicleId, km: 30000));
      await notifier.add(await makeRecord(vehicleId, km: 40000));

      final all = await db.serviceRecordDao.getByVehicleId(vehicleId);
      expect(all.length, equals(2));
    });
  });

  group('ServiceRecordMutation.update', () {
    test('actualiza el registro sin duplicar', () async {
      final vehicleId = await insertVehicle();
      final record = await makeRecord(vehicleId);
      final recordId = await db.serviceRecordDao.insert(record);
      final inserted =
          (await db.serviceRecordDao.getById(vehicleId, recordId))!;
      final notifier = container.read(serviceRecordMutationProvider.notifier);

      await notifier.updateRecord(inserted.copyWith(kmAtService: 35000));

      final all = await db.serviceRecordDao.getByVehicleId(vehicleId);
      expect(all.length, equals(1)); // sin duplicado
      expect(all.first.kmAtService, equals(35000));
    });

    test('update de notes persiste el nuevo valor', () async {
      final vehicleId = await insertVehicle();
      final record = await makeRecord(vehicleId);
      final recordId = await db.serviceRecordDao.insert(record);
      final inserted =
          (await db.serviceRecordDao.getById(vehicleId, recordId))!;
      final notifier = container.read(serviceRecordMutationProvider.notifier);

      await notifier.updateRecord(inserted.copyWith(notes: 'Revisión completa'));

      final updated =
          await db.serviceRecordDao.getById(vehicleId, recordId);
      expect(updated!.notes, equals('Revisión completa'));
    });
  });

  group('ServiceRecordMutation.delete', () {
    test('elimina el registro de la DB', () async {
      final vehicleId = await insertVehicle();
      final record = await makeRecord(vehicleId);
      final recordId = await db.serviceRecordDao.insert(record);
      final notifier = container.read(serviceRecordMutationProvider.notifier);

      await notifier.delete(recordId);

      final all = await db.serviceRecordDao.getByVehicleId(vehicleId);
      expect(all, isEmpty);
    });

    test('no elimina otros registros al borrar uno', () async {
      final vehicleId = await insertVehicle();
      final r1 = await makeRecord(vehicleId, km: 30000);
      final r2 = await makeRecord(vehicleId, km: 40000);
      final id1 = await db.serviceRecordDao.insert(r1);
      await db.serviceRecordDao.insert(r2);
      final notifier = container.read(serviceRecordMutationProvider.notifier);

      await notifier.delete(id1);

      final all = await db.serviceRecordDao.getByVehicleId(vehicleId);
      expect(all.length, equals(1));
      expect(all.first.kmAtService, equals(40000));
    });
  });
}
