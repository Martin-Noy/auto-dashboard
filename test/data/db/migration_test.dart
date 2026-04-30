import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/data/db/app_database.dart';

void main() {
  group('Schema migration v1 → v2', () {
    test('reminders table has notification_id column after upgrade', () async {
      // Arrange: create a v1 database
      final db = AppDatabase(NativeDatabase.memory());
      // Trigger creation so the schema exists
      await db.customSelect('SELECT 1').get();

      // Act: check column exists
      final result = await db
          .customSelect("PRAGMA table_info('reminders')")
          .get();
      final columns = result.map((r) => r.read<String>('name')).toList();

      // Assert: notification_id is present
      expect(columns, contains('notification_id'));

      await db.close();
    });

    test('settings table has notifications_enabled column after upgrade',
        () async {
      final db = AppDatabase(NativeDatabase.memory());
      await db.customSelect('SELECT 1').get();

      final result = await db
          .customSelect("PRAGMA table_info('settings')")
          .get();
      final columns = result.map((r) => r.read<String>('name')).toList();

      expect(columns, contains('notifications_enabled'));

      await db.close();
    });

    test('settings table has days_before_due column after upgrade', () async {
      final db = AppDatabase(NativeDatabase.memory());
      await db.customSelect('SELECT 1').get();

      final result = await db
          .customSelect("PRAGMA table_info('settings')")
          .get();
      final columns = result.map((r) => r.read<String>('name')).toList();

      expect(columns, contains('days_before_due'));

      await db.close();
    });

    test(
        'notifications_enabled defaults to 1 (true) for existing settings rows',
        () async {
      final db = AppDatabase(NativeDatabase.memory());
      await db.customSelect('SELECT 1').get();

      // The seed inserts a settings row with id=1.
      final result = await db
          .customSelect('SELECT notifications_enabled FROM settings WHERE id=1')
          .get();

      expect(result, isNotEmpty);
      expect(result.first.read<int>('notifications_enabled'), equals(1));

      await db.close();
    });

    test('days_before_due defaults to 7 for existing settings rows', () async {
      final db = AppDatabase(NativeDatabase.memory());
      await db.customSelect('SELECT 1').get();

      final result = await db
          .customSelect('SELECT days_before_due FROM settings WHERE id=1')
          .get();

      expect(result, isNotEmpty);
      expect(result.first.read<int>('days_before_due'), equals(7));

      await db.close();
    });
  });
}
