import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/data/db/app_database.dart';
import 'package:auto_dashboard/data/providers/dao_providers.dart';
import 'package:auto_dashboard/domain/models/vehicle.dart';
import 'package:auto_dashboard/features/vehicles/providers/vehicle_mutation_provider.dart';

import '../../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;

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

  setUp(() async {
    db = await openTestDatabase();
    container = ProviderContainer(
      overrides: [
        // Override vehicleDaoProvider to use in-memory test DB
        vehicleDaoProvider.overrideWithValue(db.vehicleDao),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  group('VehicleMutation - addVehicle', () {
    test('agrega el vehículo a la DB', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final vehicle = makeVehicle(make: 'Ford', model: 'Ranger');

      await notifier.addVehicle(vehicle);

      final all = await db.vehicleDao.getAll();
      expect(all.length, equals(1));
      expect(all.first.make, equals('Ford'));
      expect(all.first.model, equals('Ranger'));
    });

    test('agrega múltiples vehículos independientemente', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);

      await notifier.addVehicle(makeVehicle(make: 'Toyota', model: 'Corolla'));
      await notifier.addVehicle(makeVehicle(make: 'VW', model: 'Gol'));

      final all = await db.vehicleDao.getAll();
      expect(all.length, equals(2));
    });
  });

  group('VehicleMutation - updateVehicle', () {
    test('actualiza los datos del vehículo existente', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final newId = await db.vehicleDao.insert(makeVehicle());
      final inserted = (await db.vehicleDao.getById(newId))!;

      await notifier.updateVehicle(inserted.copyWith(model: 'Hilux'));

      final result = await db.vehicleDao.getById(newId);
      expect(result!.model, equals('Hilux'));
    });

    test('no afecta otros vehículos al actualizar uno', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final id1 = await db.vehicleDao.insert(makeVehicle(make: 'Toyota'));
      final id2 = await db.vehicleDao.insert(makeVehicle(make: 'Ford'));

      final inserted1 = (await db.vehicleDao.getById(id1))!;
      await notifier.updateVehicle(inserted1.copyWith(make: 'Honda'));

      final result2 = await db.vehicleDao.getById(id2);
      expect(result2!.make, equals('Ford'));
    });
  });

  group('VehicleMutation - deleteVehicle', () {
    test('elimina el vehículo de la DB', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final newId = await db.vehicleDao.insert(makeVehicle());

      await notifier.deleteVehicle(newId);

      final result = await db.vehicleDao.getById(newId);
      expect(result, isNull);
    });

    test('no afecta otros vehículos al eliminar uno', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final id1 = await db.vehicleDao.insert(makeVehicle(make: 'Toyota'));
      final id2 = await db.vehicleDao.insert(makeVehicle(make: 'Ford'));

      await notifier.deleteVehicle(id1);

      final all = await db.vehicleDao.getAll();
      expect(all.length, equals(1));
      expect(all.first.id, equals(id2));
    });
  });

  group('VehicleMutation - updateKm', () {
    test('actualiza el km del vehículo cuando el nuevo es mayor', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final newId =
          await db.vehicleDao.insert(makeVehicle(currentKm: 50000));

      await notifier.updateKm(newId, 60000);

      final result = await db.vehicleDao.getById(newId);
      expect(result!.currentKm, equals(60000));
    });

    test('actualiza el km cuando es igual al actual (mismo valor es válido)',
        () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final newId =
          await db.vehicleDao.insert(makeVehicle(currentKm: 50000));

      await notifier.updateKm(newId, 50000);

      // State should be data (not error)
      final state = container.read(vehicleMutationProvider);
      expect(state.hasError, isFalse);
    });

    test('rechaza el km cuando el nuevo es menor al actual', () async {
      final notifier = container.read(vehicleMutationProvider.notifier);
      final newId =
          await db.vehicleDao.insert(makeVehicle(currentKm: 50000));

      await notifier.updateKm(newId, 40000);

      // State should have an error
      final state = container.read(vehicleMutationProvider);
      expect(state.hasError, isTrue);
      expect(state.error, isA<ArgumentError>());
    });

    test('actualiza lastKmUpdateAt junto con el km', () async {
      // Insertamos el vehículo con una fecha antigua para poder diferenciar
      final oldDate = DateTime(2020, 1, 1).toUtc();
      final vehicle = makeVehicle(currentKm: 50000);
      // Usamos la API del DAO directamente para insertar con fecha controlada
      final newId = await db.vehicleDao.insert(
        vehicle.copyWith(lastKmUpdateAt: oldDate),
      );
      final notifier = container.read(vehicleMutationProvider.notifier);

      await notifier.updateKm(newId, 55000);

      final result = await db.vehicleDao.getById(newId);
      expect(result!.lastKmUpdateAt.isAfter(oldDate), isTrue);
    });
  });
}
