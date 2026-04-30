import 'package:drift/drift.dart';

import '../app_database.dart';
import '../mappers/settings_mapper.dart';
import '../../../domain/models/app_settings.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [Settings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  /// Retorna el row único de settings (id=1), o null si todavía no existe.
  Future<AppSettings?> getSettings() async {
    final row = await (db.select(db.settings)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    return row?.toDomain();
  }

  Stream<AppSettings?> watch() {
    return (db.select(db.settings)..where((t) => t.id.equals(1)))
        .watchSingleOrNull()
        .map((row) => row?.toDomain());
  }

  /// Upsert — siempre escribe en id=1.
  Future<void> upsert(AppSettings s) {
    return db.into(db.settings).insertOnConflictUpdate(s.toCompanion());
  }
}
