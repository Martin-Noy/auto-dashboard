// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appSettingsHash() => r'c244e85ae0f96bbe864a809b0f1d5332ba8527d6';

/// Stream provider de [AppSettings]. Emite el row único (id=1).
///
/// La UI se suscribe a este provider para reaccionar a cambios en tiempo real.
///
/// Copied from [appSettings].
@ProviderFor(appSettings)
final appSettingsProvider = AutoDisposeStreamProvider<AppSettings?>.internal(
  appSettings,
  name: r'appSettingsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appSettingsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppSettingsRef = AutoDisposeStreamProviderRef<AppSettings?>;
String _$settingsMutationHash() => r'226782cf07ee2c9be4b52781d830afd2dc9e5339';

/// Mutation provider para operaciones sobre settings.
///
/// Expone [toggleNotifications] y [updateDaysBefore].
/// Ambas operaciones persisten en DB y disparan un reschedule.
///
/// Copied from [SettingsMutation].
@ProviderFor(SettingsMutation)
final settingsMutationProvider =
    AutoDisposeAsyncNotifierProvider<SettingsMutation, void>.internal(
  SettingsMutation.new,
  name: r'settingsMutationProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$settingsMutationHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SettingsMutation = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
