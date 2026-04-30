import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../domain/models/service_record.dart';

/// Widget presentacional puro — muestra los últimos servicios (máx. 3).
/// No accede a providers. El container es responsable de pasar los records
/// ya ordenados y limitados a 3.
///
/// [typeLabelFor] convierte un ServiceRecord en su label de tipo.
/// [onVerTodoTap] navega al historial completo.
class RecentServicesCard extends StatelessWidget {
  const RecentServicesCard({
    super.key,
    required this.records,
    required this.typeLabelFor,
    required this.onVerTodoTap,
  });

  final List<ServiceRecord> records;
  final String Function(ServiceRecord) typeLabelFor;
  final VoidCallback onVerTodoTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Limitar a 3 por si acaso el container pasa más
    final visible = records.take(3).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Servicios recientes',
                  style: theme.textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: onVerTodoTap,
                  child: const Text('Ver todo'),
                ),
              ],
            ),
            const SizedBox(height: 4),
            if (visible.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'Sin servicios recientes',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            else
              ...visible.map(
                (r) => _RecentServiceRow(
                  record: r,
                  typeLabel: typeLabelFor(r),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _RecentServiceRow extends StatelessWidget {
  const _RecentServiceRow({
    required this.record,
    required this.typeLabel,
  });

  final ServiceRecord record;
  final String typeLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateStr =
        DateFormat('dd/MM/yyyy').format(record.serviceDate.toLocal());

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(typeLabel, style: theme.textTheme.bodyMedium),
          ),
          Text(
            '$dateStr · ${record.kmAtService} km',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
