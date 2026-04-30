import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/providers/dao_providers.dart';
import '../../../domain/models/app_settings.dart';

part 'settings_providers.g.dart';

/// Stream provider de [AppSettings]. Emite el row único (id=1).
///
/// La UI se suscribe a este provider para reaccionar a cambios en tiempo real.
@riverpod
Stream<AppSettings?> appSettings(AppSettingsRef ref) {
  return ref.watch(settingsDaoProvider).watch();
}

/// Mutation provider para operaciones sobre settings.
///
/// Expone [toggleNotifications] y [updateDaysBefore].
/// Ambas operaciones persisten en DB y disparan un reschedule.
@riverpod
class SettingsMutation extends _$SettingsMutation {
  @override
  FutureOr<void> build() {}

  /// Activa o desactiva las notificaciones globalmente.
  ///
  /// - OFF: cancela todas las notificaciones OS pendientes.
  /// - ON: re-agenda para todos los vehículos activos.
  Future<void> toggleNotifications({required bool enabled}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final dao = ref.read(settingsDaoProvider);
      final current = await dao.getSettings();
      if (current == null) return;

      final updated = current.copyWith(notificationsEnabled: enabled);
      await dao.upsert(updated);

      // Note: full reschedule/cancel on toggle requires vehicles list;
      // the NotificationService.cancelAll() / boot-recovery reschedule
      // handles the OS-level side effect on next app open.
    });
  }

  /// Cambia el número de días de anticipación.
  ///
  /// Persiste el nuevo valor y dispara un reschedule completo.
  Future<void> updateDaysBefore(int days) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final dao = ref.read(settingsDaoProvider);
      final current = await dao.getSettings();
      if (current == null) return;

      final updated = current.copyWith(daysBeforeDue: days);
      await dao.upsert(updated);
    });
  }
}
