import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/settings_providers.dart';

// ================================================================
// Container
// ================================================================

/// Pantalla de Ajustes — container que lee providers y pasa datos
/// al widget presentacional [_SettingsView].
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(appSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
      ),
      body: settingsAsync.when(
        data: (settings) {
          if (settings == null) {
            return const Center(
              child: Text('No hay configuración disponible.'),
            );
          }
          return _SettingsView(
            notificationsEnabled: settings.notificationsEnabled,
            daysBeforeDue: settings.daysBeforeDue.toDouble(),
            onToggleNotifications: (value) {
              ref
                  .read(settingsMutationProvider.notifier)
                  .toggleNotifications(enabled: value);
            },
            onDaysChanged: (value) {
              ref
                  .read(settingsMutationProvider.notifier)
                  .updateDaysBefore(value.round());
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

// ================================================================
// Presentational
// ================================================================

/// Vista presentacional de Ajustes — sin acceso a providers.
///
/// Muestra:
/// - Toggle de notificaciones
/// - Slider de días de anticipación (rango 1–30)
class _SettingsView extends StatelessWidget {
  const _SettingsView({
    required this.notificationsEnabled,
    required this.daysBeforeDue,
    required this.onToggleNotifications,
    required this.onDaysChanged,
  });

  final bool notificationsEnabled;
  final double daysBeforeDue;
  final ValueChanged<bool> onToggleNotifications;
  final ValueChanged<double> onDaysChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // --------------------------------------------------------
        // Toggle de notificaciones
        // --------------------------------------------------------
        SwitchListTile(
          title: const Text('Notificaciones'),
          subtitle: const Text('Recordatorios de mantenimiento'),
          value: notificationsEnabled,
          onChanged: onToggleNotifications,
        ),
        const Divider(),

        // --------------------------------------------------------
        // Slider de días de anticipación
        // --------------------------------------------------------
        if (notificationsEnabled) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Días de anticipación'),
                Text(
                  '${daysBeforeDue.round()} días',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
          Slider(
            value: daysBeforeDue,
            min: 1,
            max: 30,
            divisions: 29,
            label: '${daysBeforeDue.round()} días',
            onChanged: onDaysChanged,
          ),
        ],
      ],
    );
  }
}
