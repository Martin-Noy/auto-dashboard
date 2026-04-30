import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/domain/models/app_settings.dart';
import 'package:auto_dashboard/features/settings/providers/settings_providers.dart';
import 'package:auto_dashboard/features/settings/screens/settings_screen.dart';

// ----------------------------------------------------------------
// Fake SettingsMutation notifier — no DB needed
// ----------------------------------------------------------------
class _FakeSettingsMutation extends SettingsMutation {
  bool? lastToggle;
  int? lastDays;

  @override
  FutureOr<void> build() {}

  @override
  Future<void> toggleNotifications({required bool enabled}) async {
    lastToggle = enabled;
  }

  @override
  Future<void> updateDaysBefore(int days) async {
    lastDays = days;
  }
}

const _enabledSettings = AppSettings(
  id: 1,
  defaultCurrency: 'ARS',
  dateFormat: 'dd/MM/yyyy',
  kmWarningThreshold: 500,
  notificationsEnabled: true,
  daysBeforeDue: 7,
);

const _disabledSettings = AppSettings(
  id: 1,
  defaultCurrency: 'ARS',
  dateFormat: 'dd/MM/yyyy',
  kmWarningThreshold: 500,
  notificationsEnabled: false,
  daysBeforeDue: 7,
);

Widget _buildWithSettings(
  AppSettings? settings, {
  _FakeSettingsMutation? mutation,
}) {
  final fakeMutation = mutation ?? _FakeSettingsMutation();
  return ProviderScope(
    overrides: [
      appSettingsProvider.overrideWith(
        (ref) => Stream.value(settings),
      ),
      settingsMutationProvider.overrideWith(() => fakeMutation),
    ],
    child: const MaterialApp(
      home: SettingsScreen(),
    ),
  );
}

void main() {
  testWidgets('renders "Ajustes" as AppBar title', (tester) async {
    await tester.pumpWidget(_buildWithSettings(_enabledSettings));
    await tester.pump();

    expect(find.text('Ajustes'), findsOneWidget);
  });

  testWidgets('renders "Notificaciones" label', (tester) async {
    await tester.pumpWidget(_buildWithSettings(_enabledSettings));
    await tester.pump();

    expect(find.text('Notificaciones'), findsOneWidget);
  });

  testWidgets('renders "Días de anticipación" when enabled', (tester) async {
    await tester.pumpWidget(_buildWithSettings(_enabledSettings));
    await tester.pump();

    expect(find.text('Días de anticipación'), findsOneWidget);
  });

  testWidgets('renders a Switch for the notifications toggle', (tester) async {
    await tester.pumpWidget(_buildWithSettings(_enabledSettings));
    await tester.pump();

    expect(find.byType(Switch), findsOneWidget);
  });

  testWidgets('renders a Slider when notifications are enabled', (tester) async {
    await tester.pumpWidget(_buildWithSettings(_enabledSettings));
    await tester.pump();

    expect(find.byType(Slider), findsOneWidget);
  });

  testWidgets('hides Slider when notifications are disabled', (tester) async {
    await tester.pumpWidget(_buildWithSettings(_disabledSettings));
    await tester.pump();

    expect(find.byType(Slider), findsNothing);
  });

  testWidgets('tapping toggle calls toggleNotifications(enabled: false)',
      (tester) async {
    final mutation = _FakeSettingsMutation();
    await tester.pumpWidget(
      _buildWithSettings(_enabledSettings, mutation: mutation),
    );
    await tester.pump();

    // Tap the switch (currently ON → should go OFF)
    await tester.tap(find.byType(Switch));
    await tester.pump();

    expect(mutation.lastToggle, equals(false));
  });
}
