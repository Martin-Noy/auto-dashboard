import 'package:drift/native.dart';

import 'package:auto_dashboard/data/db/app_database.dart';

/// Crea una instancia de AppDatabase en memoria para tests.
/// Todas las migraciones (incluyendo seed) se aplican automáticamente.
Future<AppDatabase> openTestDatabase() async {
  final db = AppDatabase(NativeDatabase.memory());
  // Trigger migration/seed ejecutando la primera query
  await db.customSelect('SELECT 1').get();
  return db;
}
