import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models/maintenance_status.dart';
import '../../../domain/models/service_record.dart';
import '../../../domain/models/vehicle.dart';
import '../../services/providers/maintenance_status_provider.dart';
import '../../services/providers/maintenance_type_providers.dart';
import '../../services/providers/service_record_providers.dart';
import '../../services/widgets/maintenance_status_card.dart';
import '../../services/widgets/recent_services_card.dart';
import '../providers/vehicle_providers.dart';
import '../providers/vehicle_mutation_provider.dart';
import '../widgets/km_update_sheet.dart';

// ─── Container ───────────────────────────────────────────────────────────────

class VehicleDetailScreen extends ConsumerWidget {
  const VehicleDetailScreen({super.key, required this.vehicleId});

  final int vehicleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicleAsync = ref.watch(vehicleByIdProvider(vehicleId));
    final maintenanceStatusAsync =
        ref.watch(maintenanceStatusProvider(vehicleId));
    final serviceRecordsAsync =
        ref.watch(serviceRecordsByVehicleProvider(vehicleId));
    final maintenanceTypesAsync = ref.watch(maintenanceTypesProvider);

    return vehicleAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        body: Center(child: Text('Error: $err')),
      ),
      data: (vehicle) {
        if (vehicle == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Detalle')),
            body: const Center(child: Text('Vehículo no encontrado')),
          );
        }

        final statuses = maintenanceStatusAsync.valueOrNull ?? [];
        final allRecords = serviceRecordsAsync.valueOrNull ?? [];
        final recentRecords = allRecords.take(3).toList();
        final typesList = maintenanceTypesAsync.valueOrNull ?? [];
        final typesMap = {for (final t in typesList) t.id: t};

        return VehicleDetailBody(
          vehicle: vehicle,
          maintenanceStatuses: statuses,
          recentServiceRecords: recentRecords,
          typeLabelFor: (r) =>
              typesMap[r.maintenanceTypeId]?.nameEs ??
              r.maintenanceTypeId.toString(),
          onEdit: () => context.go('/vehicles/${vehicle.id}/edit'),
          onDelete: () => _confirmDelete(context, ref, vehicle),
          onKmUpdate: () => _showKmSheet(context, ref, vehicle),
          onVerTodoTap: () =>
              context.go('/vehicles/${vehicle.id}/services'),
        );
      },
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Vehicle vehicle,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar vehículo'),
        content: Text(
          '¿Confirmás que querés eliminar ${vehicle.make} ${vehicle.model}? Esta acción no se puede deshacer.',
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
      await ref.read(vehicleMutationProvider.notifier).deleteVehicle(vehicle.id);
      if (context.mounted) context.go('/vehicles');
    }
  }

  void _showKmSheet(BuildContext context, WidgetRef ref, Vehicle vehicle) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => KmUpdateSheet(
        currentKm: vehicle.currentKm,
        onConfirm: (newKm) {
          Navigator.of(context).pop();
          ref
              .read(vehicleMutationProvider.notifier)
              .updateKm(vehicle.id, newKm);
        },
      ),
    );
  }
}

// ─── Presentational ──────────────────────────────────────────────────────────

class VehicleDetailBody extends StatelessWidget {
  const VehicleDetailBody({
    super.key,
    required this.vehicle,
    required this.onEdit,
    required this.onDelete,
    required this.onKmUpdate,
    required this.onVerTodoTap,
    this.maintenanceStatuses = const [],
    this.recentServiceRecords = const [],
    this.typeLabelFor,
  });

  final Vehicle vehicle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onKmUpdate;
  final VoidCallback onVerTodoTap;
  final List<MaintenanceStatus> maintenanceStatuses;
  final List<ServiceRecord> recentServiceRecords;
  final String Function(ServiceRecord)? typeLabelFor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('${vehicle.make} ${vehicle.model}'),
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
          _InfoCard(
            children: [
              _DetailRow(label: 'Marca', value: vehicle.make),
              _DetailRow(label: 'Modelo', value: vehicle.model),
              _DetailRow(label: 'Año', value: vehicle.year.toString()),
              _DetailRow(label: 'Combustible', value: _fuelLabel(vehicle.fuelType)),
              _DetailRow(label: 'GNC', value: vehicle.hasGnc ? 'Sí' : 'No'),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kilometraje actual',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${vehicle.currentKm} km',
                          style: theme.textTheme.headlineSmall,
                        ),
                      ],
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: onKmUpdate,
                    icon: const Icon(Icons.speed),
                    label: const Text('Actualizar km'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          MaintenanceStatusCard(statuses: maintenanceStatuses),
          const SizedBox(height: 12),
          RecentServicesCard(
            records: recentServiceRecords,
            typeLabelFor: typeLabelFor ?? (r) => r.maintenanceTypeId.toString(),
            onVerTodoTap: onVerTodoTap,
          ),
        ],
      ),
    );
  }

  String _fuelLabel(String fuelType) {
    switch (fuelType) {
      case 'nafta':
        return 'Nafta';
      case 'diesel':
        return 'Diesel';
      case 'híbrido':
        return 'Híbrido';
      case 'eléctrico':
        return 'Eléctrico';
      default:
        return fuelType;
    }
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: children,
        ),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(value, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
