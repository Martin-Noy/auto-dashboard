import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../domain/models/service_record.dart';
import '../providers/maintenance_type_providers.dart';
import '../providers/service_record_mutation_provider.dart';
import '../providers/service_record_providers.dart';

// ─── Container ───────────────────────────────────────────────────────────────

class ServiceDetailScreen extends ConsumerWidget {
  const ServiceDetailScreen({
    super.key,
    required this.vehicleId,
    required this.serviceId,
  });

  final int vehicleId;
  final int serviceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordAsync =
        ref.watch(serviceRecordByIdProvider(vehicleId, serviceId));
    final typesAsync = ref.watch(maintenanceTypesProvider);

    final record = recordAsync.valueOrNull;
    final types = typesAsync.valueOrNull ?? [];
    final typeMap = {for (final t in types) t.id: t.nameEs};

    if (recordAsync.isLoading || typesAsync.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (recordAsync.error != null) {
      return Scaffold(
        body: Center(child: Text('Error: ${recordAsync.error}')),
      );
    }
    if (record == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalle de servicio')),
        body: const Center(child: Text('Registro no encontrado')),
      );
    }
    return ServiceDetailBody(
      record: record,
      typeLabel: typeMap[record.maintenanceTypeId] ??
          'Tipo ${record.maintenanceTypeId}',
      onEdit: () => context.go(
        '/vehicles/$vehicleId/services/$serviceId/edit',
      ),
      onDelete: () => _confirmDelete(context, ref, record),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    ServiceRecord record,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar servicio'),
        content: const Text(
          '¿Confirmás que querés eliminar este registro de servicio? Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await ref
          .read(serviceRecordMutationProvider.notifier)
          .delete(record.id);
      if (context.mounted) {
        context.go('/vehicles/$vehicleId/services');
      }
    }
  }
}

// ─── Presentational ──────────────────────────────────────────────────────────

class ServiceDetailBody extends StatelessWidget {
  const ServiceDetailBody({
    super.key,
    required this.record,
    required this.onEdit,
    required this.onDelete,
    this.typeLabel,
  });

  final ServiceRecord record;
  final String? typeLabel;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final dateStr =
        DateFormat('dd/MM/yyyy').format(record.serviceDate.toLocal());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de servicio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Editar',
            onPressed: onEdit,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Eliminar',
            onPressed: onDelete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DetailRow(
                    label: 'Tipo de mantenimiento',
                    value: typeLabel ?? record.maintenanceTypeId.toString(),
                  ),
                  _DetailRow(label: 'Fecha', value: dateStr),
                  _DetailRow(
                    label: 'Kilometraje',
                    value: '${record.kmAtService} km',
                  ),
                  if (record.cost != null)
                    _DetailRow(
                      label: 'Costo',
                      value: '\$${record.cost!.toStringAsFixed(2)}',
                    ),
                  if (record.notes != null && record.notes!.isNotEmpty)
                    _DetailRow(label: 'Notas', value: record.notes!),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
