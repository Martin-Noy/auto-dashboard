// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_type.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MaintenanceType {
  int get id => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get nameEs => throw _privateConstructorUsedError;
  int get defaultIntervalKm => throw _privateConstructorUsedError;
  int get defaultIntervalMonths => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceTypeCopyWith<MaintenanceType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceTypeCopyWith<$Res> {
  factory $MaintenanceTypeCopyWith(
          MaintenanceType value, $Res Function(MaintenanceType) then) =
      _$MaintenanceTypeCopyWithImpl<$Res, MaintenanceType>;
  @useResult
  $Res call(
      {int id,
      String code,
      String nameEs,
      int defaultIntervalKm,
      int defaultIntervalMonths});
}

/// @nodoc
class _$MaintenanceTypeCopyWithImpl<$Res, $Val extends MaintenanceType>
    implements $MaintenanceTypeCopyWith<$Res> {
  _$MaintenanceTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? nameEs = null,
    Object? defaultIntervalKm = null,
    Object? defaultIntervalMonths = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      nameEs: null == nameEs
          ? _value.nameEs
          : nameEs // ignore: cast_nullable_to_non_nullable
              as String,
      defaultIntervalKm: null == defaultIntervalKm
          ? _value.defaultIntervalKm
          : defaultIntervalKm // ignore: cast_nullable_to_non_nullable
              as int,
      defaultIntervalMonths: null == defaultIntervalMonths
          ? _value.defaultIntervalMonths
          : defaultIntervalMonths // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MaintenanceTypeImplCopyWith<$Res>
    implements $MaintenanceTypeCopyWith<$Res> {
  factory _$$MaintenanceTypeImplCopyWith(_$MaintenanceTypeImpl value,
          $Res Function(_$MaintenanceTypeImpl) then) =
      __$$MaintenanceTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String code,
      String nameEs,
      int defaultIntervalKm,
      int defaultIntervalMonths});
}

/// @nodoc
class __$$MaintenanceTypeImplCopyWithImpl<$Res>
    extends _$MaintenanceTypeCopyWithImpl<$Res, _$MaintenanceTypeImpl>
    implements _$$MaintenanceTypeImplCopyWith<$Res> {
  __$$MaintenanceTypeImplCopyWithImpl(
      _$MaintenanceTypeImpl _value, $Res Function(_$MaintenanceTypeImpl) _then)
      : super(_value, _then);

  /// Create a copy of MaintenanceType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? code = null,
    Object? nameEs = null,
    Object? defaultIntervalKm = null,
    Object? defaultIntervalMonths = null,
  }) {
    return _then(_$MaintenanceTypeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      nameEs: null == nameEs
          ? _value.nameEs
          : nameEs // ignore: cast_nullable_to_non_nullable
              as String,
      defaultIntervalKm: null == defaultIntervalKm
          ? _value.defaultIntervalKm
          : defaultIntervalKm // ignore: cast_nullable_to_non_nullable
              as int,
      defaultIntervalMonths: null == defaultIntervalMonths
          ? _value.defaultIntervalMonths
          : defaultIntervalMonths // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$MaintenanceTypeImpl implements _MaintenanceType {
  const _$MaintenanceTypeImpl(
      {required this.id,
      required this.code,
      required this.nameEs,
      required this.defaultIntervalKm,
      required this.defaultIntervalMonths});

  @override
  final int id;
  @override
  final String code;
  @override
  final String nameEs;
  @override
  final int defaultIntervalKm;
  @override
  final int defaultIntervalMonths;

  @override
  String toString() {
    return 'MaintenanceType(id: $id, code: $code, nameEs: $nameEs, defaultIntervalKm: $defaultIntervalKm, defaultIntervalMonths: $defaultIntervalMonths)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.nameEs, nameEs) || other.nameEs == nameEs) &&
            (identical(other.defaultIntervalKm, defaultIntervalKm) ||
                other.defaultIntervalKm == defaultIntervalKm) &&
            (identical(other.defaultIntervalMonths, defaultIntervalMonths) ||
                other.defaultIntervalMonths == defaultIntervalMonths));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, code, nameEs, defaultIntervalKm, defaultIntervalMonths);

  /// Create a copy of MaintenanceType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceTypeImplCopyWith<_$MaintenanceTypeImpl> get copyWith =>
      __$$MaintenanceTypeImplCopyWithImpl<_$MaintenanceTypeImpl>(
          this, _$identity);
}

abstract class _MaintenanceType implements MaintenanceType {
  const factory _MaintenanceType(
      {required final int id,
      required final String code,
      required final String nameEs,
      required final int defaultIntervalKm,
      required final int defaultIntervalMonths}) = _$MaintenanceTypeImpl;

  @override
  int get id;
  @override
  String get code;
  @override
  String get nameEs;
  @override
  int get defaultIntervalKm;
  @override
  int get defaultIntervalMonths;

  /// Create a copy of MaintenanceType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceTypeImplCopyWith<_$MaintenanceTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
