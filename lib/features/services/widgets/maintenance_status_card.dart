import 'package:flutter/material.dart';

import '../../../domain/models/maintenance_status.dart';

/// Widget presentacional puro — muestra el estado de mantenimiento por tipo.
/// No accede a providers. Recibe [statuses] ya calculados.
///
/// Código de color:
/// - Verde (al día) → isOverdue = false y neverServiced = false
/// - Rojo (vencido) → isOverdue = true y neverServiced = false
/// - Naranja (nunca realizado) → neverServiced = true
class MaintenanceStatusCard extends StatelessWidget {
  const MaintenanceStatusCard({
    super.key,
    required this.statuses,
  });

  final List<MaintenanceStatus> statuses;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Servicios pendientes',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (statuses.isEmpty)
              Text(
                'Sin información de mantenimiento',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              )
            else
              ...statuses.map((s) => _StatusRow(status: s)),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({required this.status});
  final MaintenanceStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final chipLabel = _chipLabel(status);
    final chipColors = _chipColors(status, theme.colorScheme);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              status.type.nameEs,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          Chip(
            label: Text(
              chipLabel,
              style: TextStyle(
                color: chipColors.onColor,
                fontSize: 12,
              ),
            ),
            backgroundColor: chipColors.backgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  static String _chipLabel(MaintenanceStatus status) {
    if (status.neverServiced) return 'Nunca realizado';
    if (status.isOverdue) return 'Vencido';
    return 'Al día';
  }

  static ({Color backgroundColor, Color onColor}) _chipColors(
    MaintenanceStatus status,
    ColorScheme colors,
  ) {
    if (status.neverServiced) {
      return (
        backgroundColor: colors.errorContainer,
        onColor: colors.onErrorContainer,
      );
    }
    if (status.isOverdue) {
      return (
        backgroundColor: colors.error,
        onColor: colors.onError,
      );
    }
    return (
      backgroundColor: colors.primaryContainer,
      onColor: colors.onPrimaryContainer,
    );
  }
}
