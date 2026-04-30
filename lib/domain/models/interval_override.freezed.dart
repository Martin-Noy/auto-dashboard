// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'interval_override.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IntervalOverride _$IntervalOverrideFromJson(Map<String, dynamic> json) {
  return _IntervalOverride.fromJson(json);
}

/// @nodoc
mixin _$IntervalOverride {
  int get id => throw _privateConstructorUsedError;
  int get vehicleId => throw _privateConstructorUsedError;
  int get maintenanceTypeId => throw _privateConstructorUsedError;
  int get intervalKm => throw _privateConstructorUsedError;
  int get intervalMonths => throw _privateConstructorUsedError;

  /// Serializes this IntervalOverride to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IntervalOverride
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IntervalOverrideCopyWith<IntervalOverride> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IntervalOverrideCopyWith<$Res> {
  factory $IntervalOverrideCopyWith(
          IntervalOverride value, $Res Function(IntervalOverride) then) =
      _$IntervalOverrideCopyWithImpl<$Res, IntervalOverride>;
  @useResult
  $Res call(
      {int id,
      int vehicleId,
      int maintenanceTypeId,
      int intervalKm,
      int intervalMonths});
}

/// @nodoc
class _$IntervalOverrideCopyWithImpl<$Res, $Val extends IntervalOverride>
    implements $IntervalOverrideCopyWith<$Res> {
  _$IntervalOverrideCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IntervalOverride
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? maintenanceTypeId = null,
    Object? intervalKm = null,
    Object? intervalMonths = null,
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
      intervalKm: null == intervalKm
          ? _value.intervalKm
          : intervalKm // ignore: cast_nullable_to_non_nullable
              as int,
      intervalMonths: null == intervalMonths
          ? _value.intervalMonths
          : intervalMonths // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IntervalOverrideImplCopyWith<$Res>
    implements $IntervalOverrideCopyWith<$Res> {
  factory _$$IntervalOverrideImplCopyWith(_$IntervalOverrideImpl value,
          $Res Function(_$IntervalOverrideImpl) then) =
      __$$IntervalOverrideImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int vehicleId,
      int maintenanceTypeId,
      int intervalKm,
      int intervalMonths});
}

/// @nodoc
class __$$IntervalOverrideImplCopyWithImpl<$Res>
    extends _$IntervalOverrideCopyWithImpl<$Res, _$IntervalOverrideImpl>
    implements _$$IntervalOverrideImplCopyWith<$Res> {
  __$$IntervalOverrideImplCopyWithImpl(_$IntervalOverrideImpl _value,
      $Res Function(_$IntervalOverrideImpl) _then)
      : super(_value, _then);

  /// Create a copy of IntervalOverride
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? maintenanceTypeId = null,
    Object? intervalKm = null,
    Object? intervalMonths = null,
  }) {
    return _then(_$IntervalOverrideImpl(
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
      intervalKm: null == intervalKm
          ? _value.intervalKm
          : intervalKm // ignore: cast_nullable_to_non_nullable
              as int,
      intervalMonths: null == intervalMonths
          ? _value.intervalMonths
          : intervalMonths // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IntervalOverrideImpl implements _IntervalOverride {
  const _$IntervalOverrideImpl(
      {required this.id,
      required this.vehicleId,
      required this.maintenanceTypeId,
      required this.intervalKm,
      required this.intervalMonths});

  factory _$IntervalOverrideImpl.fromJson(Map<String, dynamic> json) =>
      _$$IntervalOverrideImplFromJson(json);

  @override
  final int id;
  @override
  final int vehicleId;
  @override
  final int maintenanceTypeId;
  @override
  final int intervalKm;
  @override
  final int intervalMonths;

  @override
  String toString() {
    return 'IntervalOverride(id: $id, vehicleId: $vehicleId, maintenanceTypeId: $maintenanceTypeId, intervalKm: $intervalKm, intervalMonths: $intervalMonths)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IntervalOverrideImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.maintenanceTypeId, maintenanceTypeId) ||
                other.maintenanceTypeId == maintenanceTypeId) &&
            (identical(other.intervalKm, intervalKm) ||
                other.intervalKm == intervalKm) &&
            (identical(other.intervalMonths, intervalMonths) ||
                other.intervalMonths == intervalMonths));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, vehicleId, maintenanceTypeId,
      intervalKm, intervalMonths);

  /// Create a copy of IntervalOverride
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IntervalOverrideImplCopyWith<_$IntervalOverrideImpl> get copyWith =>
      __$$IntervalOverrideImplCopyWithImpl<_$IntervalOverrideImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IntervalOverrideImplToJson(
      this,
    );
  }
}

abstract class _IntervalOverride implements IntervalOverride {
  const factory _IntervalOverride(
      {required final int id,
      required final int vehicleId,
      required final int maintenanceTypeId,
      required final int intervalKm,
      required final int intervalMonths}) = _$IntervalOverrideImpl;

  factory _IntervalOverride.fromJson(Map<String, dynamic> json) =
      _$IntervalOverrideImpl.fromJson;

  @override
  int get id;
  @override
  int get vehicleId;
  @override
  int get maintenanceTypeId;
  @override
  int get intervalKm;
  @override
  int get intervalMonths;

  /// Create a copy of IntervalOverride
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IntervalOverrideImplCopyWith<_$IntervalOverrideImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
