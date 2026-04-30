// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dao_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$vehicleDaoHash() => r'8ebe50dbb2ea7f866918f33affc61ea1fd4b6e79';

/// See also [vehicleDao].
@ProviderFor(vehicleDao)
final vehicleDaoProvider = AutoDisposeProvider<VehicleDao>.internal(
  vehicleDao,
  name: r'vehicleDaoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$vehicleDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef VehicleDaoRef = AutoDisposeProviderRef<VehicleDao>;
String _$maintenanceTypeDaoHash() =>
    r'9e58081541764b05804d40c9a2d10f5b728c08b1';

/// See also [maintenanceTypeDao].
@ProviderFor(maintenanceTypeDao)
final maintenanceTypeDaoProvider =
    AutoDisposeProvider<MaintenanceTypeDao>.internal(
  maintenanceTypeDao,
  name: r'maintenanceTypeDaoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$maintenanceTypeDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MaintenanceTypeDaoRef = AutoDisposeProviderRef<MaintenanceTypeDao>;
String _$serviceRecordDaoHash() => r'8963a0fab02348c1cdf3b07b0a96ecf773354ecb';

/// See also [serviceRecordDao].
@ProviderFor(serviceRecordDao)
final serviceRecordDaoProvider = AutoDisposeProvider<ServiceRecordDao>.internal(
  serviceRecordDao,
  name: r'serviceRecordDaoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$serviceRecordDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ServiceRecordDaoRef = AutoDisposeProviderRef<ServiceRecordDao>;
String _$intervalOverrideDaoHash() =>
    r'7f73b73628994dfa4b61eaef7df7dcef4a6edd90';

/// See also [intervalOverrideDao].
@ProviderFor(intervalOverrideDao)
final intervalOverrideDaoProvider =
    AutoDisposeProvider<IntervalOverrideDao>.internal(
  intervalOverrideDao,
  name: r'intervalOverrideDaoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$intervalOverrideDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IntervalOverrideDaoRef = AutoDisposeProviderRef<IntervalOverrideDao>;
String _$reminderDaoHash() => r'9794e2ae8117808245cc02229e054b0c246ed5d0';

/// See also [reminderDao].
@ProviderFor(reminderDao)
final reminderDaoProvider = AutoDisposeProvider<ReminderDao>.internal(
  reminderDao,
  name: r'reminderDaoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$reminderDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ReminderDaoRef = AutoDisposeProviderRef<ReminderDao>;
String _$settingsDaoHash() => r'b63849b4694c2b39325aeaf2ea3f830cf531a6dd';

/// See also [settingsDao].
@ProviderFor(settingsDao)
final settingsDaoProvider = AutoDisposeProvider<SettingsDao>.internal(
  settingsDao,
  name: r'settingsDaoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$settingsDaoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SettingsDaoRef = AutoDisposeProviderRef<SettingsDao>;
String _$notificationServiceHash() =>
    r'3445486f88edcb5947c6a446ffee0aec442162b2';

/// Provider keepAlive que expone el singleton [NotificationService].
///
/// La instancia real se inyecta vía override en [main.dart] después de
/// [NotificationService.init]. Los tests lo sobrescriben con un fake.
///
/// Copied from [notificationService].
@ProviderFor(notificationService)
final notificationServiceProvider = Provider<NotificationService>.internal(
  notificationService,
  name: r'notificationServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$notificationServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NotificationServiceRef = ProviderRef<NotificationService>;
String _$reminderSchedulerHash() => r'9f8bc2a0edd75b99decf25ab95032aec999c1c84';

/// Provider del [ReminderScheduler].
///
/// Lee tanto [notificationServiceProvider] como [reminderDaoProvider]
/// para construir el scheduler con sus dependencias inyectadas.
///
/// Copied from [reminderScheduler].
@ProviderFor(reminderScheduler)
final reminderSchedulerProvider =
    AutoDisposeProvider<ReminderScheduler>.internal(
  reminderScheduler,
  name: r'reminderSchedulerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$reminderSchedulerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ReminderSchedulerRef = AutoDisposeProviderRef<ReminderScheduler>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
