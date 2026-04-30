import 'package:flutter/material.dart';

/// Presentational widget para el estado vacío de la lista de vehículos.
class VehicleEmptyState extends StatelessWidget {
  const VehicleEmptyState({
    super.key,
    required this.onAddVehicle,
  });

  final VoidCallback onAddVehicle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_car_outlined,
              size: 80,
              color: theme.colorScheme.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 24),
            Text(
              'Todavía no tenés vehículos',
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Agregá tu primer vehículo para empezar a registrar el mantenimiento.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: onAddVehicle,
              icon: const Icon(Icons.add),
              label: const Text('Agregar vehículo'),
            ),
          ],
        ),
      ),
    );
  }
}
