import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models/service_record.dart';
import '../providers/maintenance_type_providers.dart';
import '../providers/service_record_providers.dart';
import '../widgets/service_record_tile.dart';

// ─── Container ───────────────────────────────────────────────────────────────

class ServiceListScreen extends ConsumerWidget {
  const ServiceListScreen({super.key, required this.vehicleId});

  final int vehicleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsAsync =
        ref.watch(serviceRecordsByVehicleProvider(vehicleId));
    final typesAsync = ref.watch(maintenanceTypesProvider);

    final records = recordsAsync.valueOrNull ?? [];
    final types = typesAsync.valueOrNull ?? [];
    final typeMap = {for (final t in types) t.id: t.nameEs};

    final isLoading = recordsAsync.isLoading || typesAsync.isLoading;
    final error = recordsAsync.error ?? typesAsync.error;

    if (isLoading && records.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (error != null && records.isEmpty) {
      return Scaffold(
        body: Center(child: Text('Error: $error')),
      );
    }

    return ServiceListBody(
      vehicleId: vehicleId,
      records: records,
      typeMap: typeMap,
      onAdd: () => context.go('/vehicles/$vehicleId/services/new'),
      onTap: (record) =>
          context.go('/vehicles/$vehicleId/services/${record.id}'),
    );
  }
}

// ─── Presentational ──────────────────────────────────────────────────────────

class ServiceListBody extends StatelessWidget {
  const ServiceListBody({
    super.key,
    required this.vehicleId,
    required this.records,
    required this.typeMap,
    required this.onAdd,
    required this.onTap,
  });

  final int vehicleId;
  final List<ServiceRecord> records;
  final Map<int, String> typeMap;
  final VoidCallback onAdd;
  final void Function(ServiceRecord) onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Historial de servicios')),
      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        tooltip: 'Agregar servicio',
        child: const Icon(Icons.add),
      ),
      body: records.isEmpty
          ? Center(
              child: Text(
                'Sin servicios registrados',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : ListView.builder(
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];
                return ServiceRecordTile(
                  record: record,
                  typeLabel: typeMap[record.maintenanceTypeId] ??
                      'Tipo ${record.maintenanceTypeId}',
                  onTap: () => onTap(record),
                );
              },
            ),
    );
  }
}
