// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_record_mutation_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$serviceRecordMutationHash() =>
    r'2bc1b1a3c63fb9d9bd424a145d98e39f8f7a15c6';

/// Notifier para mutaciones CRUD de registros de service.
/// Estado == void porque los reads se hacen via stream (serviceRecordsByVehicleProvider).
///
/// Copied from [ServiceRecordMutation].
@ProviderFor(ServiceRecordMutation)
final serviceRecordMutationProvider =
    AutoDisposeAsyncNotifierProvider<ServiceRecordMutation, void>.internal(
  ServiceRecordMutation.new,
  name: r'serviceRecordMutationProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$serviceRecordMutationHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ServiceRecordMutation = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
