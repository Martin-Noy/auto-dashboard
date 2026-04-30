import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/providers/dao_providers.dart';
import 'domain/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar NotificationService antes de runApp para que el
  // canal de Android y el timezone estén listos antes de cualquier schedule.
  final notificationService = await NotificationService.init(
    onNotificationTap: AppRouter.onNotificationTap,
  );

  runApp(
    ProviderScope(
      overrides: [
        // Inyectar el singleton ya inicializado en el árbol de providers.
        notificationServiceProvider.overrideWithValue(notificationService),
      ],
      child: const AutoDashboardApp(),
    ),
  );
}

class AutoDashboardApp extends StatelessWidget {
  const AutoDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Auto Dashboard',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: AppRouter.router,
    );
  }
}
