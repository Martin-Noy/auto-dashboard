import 'dart:convert';

import 'package:go_router/go_router.dart';

import '../../features/settings/screens/settings_screen.dart';
import '../../features/vehicles/screens/vehicle_list_screen.dart';
import '../../features/vehicles/screens/vehicle_detail_screen.dart';
import '../../features/vehicles/screens/vehicle_form_screen.dart';
import '../../features/services/screens/service_list_screen.dart';
import '../../features/services/screens/service_detail_screen.dart';
import '../../features/services/screens/service_form_screen.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/vehicles',
    routes: [
      GoRoute(
        path: '/vehicles',
        builder: (context, state) => const VehicleListScreen(),
      ),
      GoRoute(
        path: '/vehicles/add',
        builder: (context, state) => const VehicleFormScreen(),
      ),
      GoRoute(
        path: '/vehicles/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return VehicleDetailScreen(vehicleId: id);
        },
      ),
      GoRoute(
        path: '/vehicles/:id/edit',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return VehicleFormScreen(vehicleId: id);
        },
      ),
      GoRoute(
        path: '/vehicles/:id/services',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ServiceListScreen(vehicleId: id);
        },
      ),
      GoRoute(
        path: '/vehicles/:id/services/new',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ServiceFormScreen(vehicleId: id);
        },
      ),
      GoRoute(
        path: '/vehicles/:id/services/:serviceId',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          final serviceId = int.parse(state.pathParameters['serviceId']!);
          return ServiceDetailScreen(vehicleId: id, serviceId: serviceId);
        },
      ),
      GoRoute(
        path: '/vehicles/:id/services/:serviceId/edit',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          final serviceId = int.parse(state.pathParameters['serviceId']!);
          return ServiceFormScreen(vehicleId: id, serviceId: serviceId);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );

  /// Callback que recibe el payload de la notificación y navega al vehículo.
  ///
  /// Formato del payload: `{"vehicleId": "42"}`
  /// Si el vehicleId no es parseable o es null, navega a la lista de vehículos.
  static void onNotificationTap(String? payload) {
    if (payload == null) {
      router.go('/vehicles');
      return;
    }

    try {
      final data = jsonDecode(payload) as Map<String, dynamic>;
      final vehicleIdStr = data['vehicleId'] as String?;
      final vehicleId = vehicleIdStr != null ? int.tryParse(vehicleIdStr) : null;

      if (vehicleId != null) {
        router.go('/vehicles/$vehicleId');
      } else {
        router.go('/vehicles');
      }
    } catch (_) {
      // Payload malformado — navegar a lista
      router.go('/vehicles');
    }
  }
}
