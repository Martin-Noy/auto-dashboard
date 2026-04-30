import 'package:drift/drift.dart';

import '../app_database.dart';
import '../../../domain/models/app_settings.dart';

extension SettingsRowMapper on SettingRow {
  AppSettings toDomain() => AppSettings(
        id: id,
        defaultCurrency: defaultCurrency,
        dateFormat: dateFormat,
        kmWarningThreshold: kmWarningThreshold,
        notificationsEnabled: notificationsEnabled != 0,
        daysBeforeDue: daysBeforeDue,
      );
}

extension AppSettingsToCompanion on AppSettings {
  SettingsCompanion toCompanion() => SettingsCompanion(
        id: Value(id),
        defaultCurrency: Value(defaultCurrency),
        dateFormat: Value(dateFormat),
        kmWarningThreshold: Value(kmWarningThreshold),
        notificationsEnabled: Value(notificationsEnabled ? 1 : 0),
        daysBeforeDue: Value(daysBeforeDue),
      );
}
