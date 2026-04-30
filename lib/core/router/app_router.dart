import 'package:go_router/go_router.dart';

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
    ],
  );
}
