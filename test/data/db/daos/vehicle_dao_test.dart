import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/test_database.dart';
import 'package:auto_dashboard/data/db/app_database.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = await openTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  Vehicle makeVehicle({
    int id = 0,
    String make = 'Toyota',
    String model = 'Corolla',
    int year = 2020,
    String fuelType = 'nafta',
    bool hasGnc = false,
    int currentKm = 50000,
  }) {
    final now = DateTime.now().toUtc();
    return Vehicle(
      id: id,
      make: make,
      model: model,
      year: year,
      fuelType: fuelType,
      hasGnc: hasGnc,
      currentKm: currentKm,
      lastKmUpdateAt: now,
      createdAt: now,
    );
  }

  group('VehicleDao', () {
    test('insert + getAll round-trip', () async {
      final vehicle = makeVehicle();
      await db.vehicleDao.insert(vehicle);

      final all = await db.vehicleDao.getAll();

      expect(all.length, equals(1));
      expect(all.first.make, equals('Toyota'));
      expect(all.first.model, equals('Corolla'));
    });

    test('getById retorna el vehículo correcto', () async {
      final vehicle = makeVehicle();
      final newId = await db.vehicleDao.insert(vehicle);

      final found = await db.vehicleDao.getById(newId);

      expect(found, isNotNull);
      expect(found!.id, equals(newId));
      expect(found.year, equals(2020));
    });

    test('getById retorna null para id inexistente', () async {
      final found = await db.vehicleDao.getById(9999);
      expect(found, isNull);
    });

    test('update persiste los cambios', () async {
      final vehicle = makeVehicle();
      final newId = await db.vehicleDao.insert(vehicle);
      final inserted = (await db.vehicleDao.getById(newId))!;

      final updated = inserted.copyWith(currentKm: 60000);
      await db.vehicleDao.updateVehicle(updated);

      final result = await db.vehicleDao.getById(newId);
      expect(result!.currentKm, equals(60000));
    });

    test('delete elimina el vehículo', () async {
      final vehicle = makeVehicle();
      final newId = await db.vehicleDao.insert(vehicle);

      await db.vehicleDao.deleteById(newId);

      final all = await db.vehicleDao.getAll();
      expect(all.where((v) => v.id == newId), isEmpty);
    });

    test('insert múltiples vehículos', () async {
      await db.vehicleDao.insert(makeVehicle(make: 'Toyota', model: 'Corolla'));
      await db.vehicleDao.insert(makeVehicle(make: 'VW', model: 'Gol'));
      await db.vehicleDao.insert(makeVehicle(make: 'Ford', model: 'Ranger'));

      final all = await db.vehicleDao.getAll();
      expect(all.length, equals(3));
    });
  });
}
