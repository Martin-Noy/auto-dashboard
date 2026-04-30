import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/models/vehicle.dart';
import '../providers/vehicle_providers.dart';
import '../providers/vehicle_mutation_provider.dart';
import '../widgets/vehicle_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/km_update_sheet.dart';

// ─── Container ───────────────────────────────────────────────────────────────

/// Container que escucha providers y orquesta los callbacks.
class VehicleListScreen extends ConsumerWidget {
  const VehicleListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehiclesAsync = ref.watch(vehicleListProvider);

    return vehiclesAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        body: Center(child: Text('Error: $err')),
      ),
      data: (vehicles) => VehicleListBody(
        vehicles: vehicles,
        onVehicleTap: (vehicle) => context.go('/vehicles/${vehicle.id}'),
        onAddVehicle: () => context.go('/vehicles/add'),
        onKmUpdate: (vehicle) => _showKmSheet(context, ref, vehicle),
      ),
    );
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

/// Widget presentacional puro — no importa ningún provider.
class VehicleListBody extends StatelessWidget {
  const VehicleListBody({
    super.key,
    required this.vehicles,
    required this.onVehicleTap,
    required this.onAddVehicle,
    required this.onKmUpdate,
  });

  final List<Vehicle> vehicles;
  final void Function(Vehicle) onVehicleTap;
  final VoidCallback onAddVehicle;
  final void Function(Vehicle) onKmUpdate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Vehículos'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddVehicle,
        tooltip: 'Agregar vehículo',
        child: const Icon(Icons.add),
      ),
      body: vehicles.isEmpty
          ? VehicleEmptyState(onAddVehicle: onAddVehicle)
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: vehicles.length,
              itemBuilder: (context, index) {
                final vehicle = vehicles[index];
                return VehicleCard(
                  vehicle: vehicle,
                  onTap: () => onVehicleTap(vehicle),
                  onKmUpdate: () => onKmUpdate(vehicle),
                );
              },
            ),
    );
  }
}
