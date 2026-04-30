import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/test_database.dart';
import 'package:auto_dashboard/data/db/app_database.dart';
import 'package:auto_dashboard/domain/models/service_record.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = await openTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  /// Inserta un vehículo y retorna su id generado.
  Future<int> _insertVehicle() async {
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

  /// Inserta un ServiceRecord y retorna el id generado.
  Future<int> _insertRecord(int vehicleId, int typeId, int km) async {
    final record = ServiceRecord(
      id: 0,
      vehicleId: vehicleId,
      maintenanceTypeId: typeId,
      serviceDate: DateTime.utc(2025, 1, 1),
      kmAtService: km,
    );
    return db.serviceRecordDao.insert(record);
  }

  group('ServiceRecordDao.getById', () {
    test('retorna el registro correcto por vehicleId e id', () async {
      final vehicleId = await _insertVehicle();
      final recordId = await _insertRecord(vehicleId, 1, 30000);

      final found =
          await db.serviceRecordDao.getById(vehicleId, recordId);

      expect(found, isNotNull);
      expect(found!.id, equals(recordId));
      expect(found.vehicleId, equals(vehicleId));
      expect(found.kmAtService, equals(30000));
    });

    test('retorna null si el id no existe para ese vehículo', () async {
      final vehicleId = await _insertVehicle();

      final found = await db.serviceRecordDao.getById(vehicleId, 9999);

      expect(found, isNull);
    });
  });

  group('ServiceRecordDao.update', () {
    test('update modifica el registro sin duplicar', () async {
      final vehicleId = await _insertVehicle();
      final recordId = await _insertRecord(vehicleId, 1, 30000);

      final original =
          (await db.serviceRecordDao.getById(vehicleId, recordId))!;
      final updated = original.copyWith(kmAtService: 35000, cost: 12500.0);

      await db.serviceRecordDao.updateRecord(updated);

      final all = await db.serviceRecordDao.getByVehicleId(vehicleId);
      expect(all.length, equals(1)); // sin duplicado
      expect(all.first.kmAtService, equals(35000));
      expect(all.first.cost, equals(12500.0));
    });

    test('update de notes persiste el nuevo valor', () async {
      final vehicleId = await _insertVehicle();
      final recordId = await _insertRecord(vehicleId, 1, 30000);

      final original =
          (await db.serviceRecordDao.getById(vehicleId, recordId))!;
      final updated = original.copyWith(notes: 'Filtro de aceite cambiado');

      await db.serviceRecordDao.updateRecord(updated);

      final result =
          await db.serviceRecordDao.getById(vehicleId, recordId);
      expect(result!.notes, equals('Filtro de aceite cambiado'));
    });
  });
}
