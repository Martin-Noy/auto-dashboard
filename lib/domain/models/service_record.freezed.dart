// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ServiceRecord {
  int get id => throw _privateConstructorUsedError;
  int get vehicleId => throw _privateConstructorUsedError;
  int get maintenanceTypeId => throw _privateConstructorUsedError;
  DateTime get serviceDate => throw _privateConstructorUsedError;
  int get kmAtService => throw _privateConstructorUsedError;
  double? get cost => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Create a copy of ServiceRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ServiceRecordCopyWith<ServiceRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceRecordCopyWith<$Res> {
  factory $ServiceRecordCopyWith(
          ServiceRecord value, $Res Function(ServiceRecord) then) =
      _$ServiceRecordCopyWithImpl<$Res, ServiceRecord>;
  @useResult
  $Res call(
      {int id,
      int vehicleId,
      int maintenanceTypeId,
      DateTime serviceDate,
      int kmAtService,
      double? cost,
      String? notes});
}

/// @nodoc
class _$ServiceRecordCopyWithImpl<$Res, $Val extends ServiceRecord>
    implements $ServiceRecordCopyWith<$Res> {
  _$ServiceRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ServiceRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? maintenanceTypeId = null,
    Object? serviceDate = null,
    Object? kmAtService = null,
    Object? cost = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      vehicleId: null == vehicleId
          ? _value.vehicleId
          : vehicleId // ignore: cast_nullable_to_non_nullable
              as int,
      maintenanceTypeId: null == maintenanceTypeId
          ? _value.maintenanceTypeId
          : maintenanceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceDate: null == serviceDate
          ? _value.serviceDate
          : serviceDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      kmAtService: null == kmAtService
          ? _value.kmAtService
          : kmAtService // ignore: cast_nullable_to_non_nullable
              as int,
      cost: freezed == cost
          ? _value.cost
          : cost // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ServiceRecordImplCopyWith<$Res>
    implements $ServiceRecordCopyWith<$Res> {
  factory _$$ServiceRecordImplCopyWith(
          _$ServiceRecordImpl value, $Res Function(_$ServiceRecordImpl) then) =
      __$$ServiceRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int vehicleId,
      int maintenanceTypeId,
      DateTime serviceDate,
      int kmAtService,
      double? cost,
      String? notes});
}

/// @nodoc
class __$$ServiceRecordImplCopyWithImpl<$Res>
    extends _$ServiceRecordCopyWithImpl<$Res, _$ServiceRecordImpl>
    implements _$$ServiceRecordImplCopyWith<$Res> {
  __$$ServiceRecordImplCopyWithImpl(
      _$ServiceRecordImpl _value, $Res Function(_$ServiceRecordImpl) _then)
      : super(_value, _then);

  /// Create a copy of ServiceRecord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? maintenanceTypeId = null,
    Object? serviceDate = null,
    Object? kmAtService = null,
    Object? cost = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$ServiceRecordImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      vehicleId: null == vehicleId
          ? _value.vehicleId
          : vehicleId // ignore: cast_nullable_to_non_nullable
              as int,
      maintenanceTypeId: null == maintenanceTypeId
          ? _value.maintenanceTypeId
          : maintenanceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceDate: null == serviceDate
          ? _value.serviceDate
          : serviceDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      kmAtService: null == kmAtService
          ? _value.kmAtService
          : kmAtService // ignore: cast_nullable_to_non_nullable
              as int,
      cost: freezed == cost
          ? _value.cost
          : cost // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ServiceRecordImpl implements _ServiceRecord {
  const _$ServiceRecordImpl(
      {required this.id,
      required this.vehicleId,
      required this.maintenanceTypeId,
      required this.serviceDate,
      required this.kmAtService,
      this.cost,
      this.notes});

  @override
  final int id;
  @override
  final int vehicleId;
  @override
  final int maintenanceTypeId;
  @override
  final DateTime serviceDate;
  @override
  final int kmAtService;
  @override
  final double? cost;
  @override
  final String? notes;

  @override
  String toString() {
    return 'ServiceRecord(id: $id, vehicleId: $vehicleId, maintenanceTypeId: $maintenanceTypeId, serviceDate: $serviceDate, kmAtService: $kmAtService, cost: $cost, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceRecordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.maintenanceTypeId, maintenanceTypeId) ||
                other.maintenanceTypeId == maintenanceTypeId) &&
            (identical(other.serviceDate, serviceDate) ||
                other.serviceDate == serviceDate) &&
            (identical(other.kmAtService, kmAtService) ||
                other.kmAtService == kmAtService) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, vehicleId, maintenanceTypeId,
      serviceDate, kmAtService, cost, notes);

  /// Create a copy of ServiceRecord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceRecordImplCopyWith<_$ServiceRecordImpl> get copyWith =>
      __$$ServiceRecordImplCopyWithImpl<_$ServiceRecordImpl>(this, _$identity);
}

abstract class _ServiceRecord implements ServiceRecord {
  const factory _ServiceRecord(
      {required final int id,
      required final int vehicleId,
      required final int maintenanceTypeId,
      required final DateTime serviceDate,
      required final int kmAtService,
      final double? cost,
      final String? notes}) = _$ServiceRecordImpl;

  @override
  int get id;
  @override
  int get vehicleId;
  @override
  int get maintenanceTypeId;
  @override
  DateTime get serviceDate;
  @override
  int get kmAtService;
  @override
  double? get cost;
  @override
  String? get notes;

  /// Create a copy of ServiceRecord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ServiceRecordImplCopyWith<_$ServiceRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
