import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/main.dart';

void main() {
  testWidgets('App renders HomeScreen con Material3', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AutoDashboardApp(),
      ),
    );

    expect(find.text('Mis Vehículos'), findsOneWidget);
    expect(find.text('Bienvenido a Auto Dashboard'), findsOneWidget);
  });
}
