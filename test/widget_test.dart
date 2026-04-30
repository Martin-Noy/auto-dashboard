import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auto_dashboard/core/theme/app_theme.dart';

void main() {
  testWidgets('AppTheme expone tema M3 con useMaterial3 = true', (WidgetTester tester) async {
    expect(AppTheme.lightTheme.useMaterial3, isTrue);
    expect(AppTheme.darkTheme.useMaterial3, isTrue);
  });

  testWidgets('ProviderScope wrappea la app correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const Scaffold(body: Text('Test')),
        ),
      ),
    );

    expect(find.text('Test'), findsOneWidget);
    expect(find.byType(ProviderScope), findsOneWidget);
  });
}
