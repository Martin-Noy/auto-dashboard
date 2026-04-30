// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MaintenanceStatus {
  MaintenanceType get type => throw _privateConstructorUsedError;
  bool get isOverdue => throw _privateConstructorUsedError;
  bool get neverServiced => throw _privateConstructorUsedError;
  DateTime? get lastServiceDate => throw _privateConstructorUsedError;
  int? get lastServiceKm => throw _privateConstructorUsedError;
  DateTime? get nextDueDate => throw _privateConstructorUsedError;
  int? get nextDueKm => throw _privateConstructorUsedError;
  int? get daysUntilDue => throw _privateConstructorUsedError;
  int? get kmUntilDue => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceStatusCopyWith<MaintenanceStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceStatusCopyWith<$Res> {
  factory $MaintenanceStatusCopyWith(
          MaintenanceStatus value, $Res Function(MaintenanceStatus) then) =
      _$MaintenanceStatusCopyWithImpl<$Res, MaintenanceStatus>;
  @useResult
  $Res call(
      {MaintenanceType type,
      bool isOverdue,
      bool neverServiced,
      DateTime? lastServiceDate,
      int? lastServiceKm,
      DateTime? nextDueDate,
      int? nextDueKm,
      int? daysUntilDue,
      int? kmUntilDue});

  $MaintenanceTypeCopyWith<$Res> get type;
}

/// @nodoc
class _$MaintenanceStatusCopyWithImpl<$Res, $Val extends MaintenanceStatus>
    implements $MaintenanceStatusCopyWith<$Res> {
  _$MaintenanceStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? isOverdue = null,
    Object? neverServiced = null,
    Object? lastServiceDate = freezed,
    Object? lastServiceKm = freezed,
    Object? nextDueDate = freezed,
    Object? nextDueKm = freezed,
    Object? daysUntilDue = freezed,
    Object? kmUntilDue = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MaintenanceType,
      isOverdue: null == isOverdue
          ? _value.isOverdue
          : isOverdue // ignore: cast_nullable_to_non_nullable
              as bool,
      neverServiced: null == neverServiced
          ? _value.neverServiced
          : neverServiced // ignore: cast_nullable_to_non_nullable
              as bool,
      lastServiceDate: freezed == lastServiceDate
          ? _value.lastServiceDate
          : lastServiceDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastServiceKm: freezed == lastServiceKm
          ? _value.lastServiceKm
          : lastServiceKm // ignore: cast_nullable_to_non_nullable
              as int?,
      nextDueDate: freezed == nextDueDate
          ? _value.nextDueDate
          : nextDueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      nextDueKm: freezed == nextDueKm
          ? _value.nextDueKm
          : nextDueKm // ignore: cast_nullable_to_non_nullable
              as int?,
      daysUntilDue: freezed == daysUntilDue
          ? _value.daysUntilDue
          : daysUntilDue // ignore: cast_nullable_to_non_nullable
              as int?,
      kmUntilDue: freezed == kmUntilDue
          ? _value.kmUntilDue
          : kmUntilDue // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  /// Create a copy of MaintenanceStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MaintenanceTypeCopyWith<$Res> get type {
    return $MaintenanceTypeCopyWith<$Res>(_value.type, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MaintenanceStatusImplCopyWith<$Res>
    implements $MaintenanceStatusCopyWith<$Res> {
  factory _$$MaintenanceStatusImplCopyWith(_$MaintenanceStatusImpl value,
          $Res Function(_$MaintenanceStatusImpl) then) =
      __$$MaintenanceStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {MaintenanceType type,
      bool isOverdue,
      bool neverServiced,
      DateTime? lastServiceDate,
      int? lastServiceKm,
      DateTime? nextDueDate,
      int? nextDueKm,
      int? daysUntilDue,
      int? kmUntilDue});

  @override
  $MaintenanceTypeCopyWith<$Res> get type;
}

/// @nodoc
class __$$MaintenanceStatusImplCopyWithImpl<$Res>
    extends _$MaintenanceStatusCopyWithImpl<$Res, _$MaintenanceStatusImpl>
    implements _$$MaintenanceStatusImplCopyWith<$Res> {
  __$$MaintenanceStatusImplCopyWithImpl(_$MaintenanceStatusImpl _value,
      $Res Function(_$MaintenanceStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of MaintenanceStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? isOverdue = null,
    Object? neverServiced = null,
    Object? lastServiceDate = freezed,
    Object? lastServiceKm = freezed,
    Object? nextDueDate = freezed,
    Object? nextDueKm = freezed,
    Object? daysUntilDue = freezed,
    Object? kmUntilDue = freezed,
  }) {
    return _then(_$MaintenanceStatusImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MaintenanceType,
      isOverdue: null == isOverdue
          ? _value.isOverdue
          : isOverdue // ignore: cast_nullable_to_non_nullable
              as bool,
      neverServiced: null == neverServiced
          ? _value.neverServiced
          : neverServiced // ignore: cast_nullable_to_non_nullable
              as bool,
      lastServiceDate: freezed == lastServiceDate
          ? _value.lastServiceDate
          : lastServiceDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastServiceKm: freezed == lastServiceKm
          ? _value.lastServiceKm
          : lastServiceKm // ignore: cast_nullable_to_non_nullable
              as int?,
      nextDueDate: freezed == nextDueDate
          ? _value.nextDueDate
          : nextDueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      nextDueKm: freezed == nextDueKm
          ? _value.nextDueKm
          : nextDueKm // ignore: cast_nullable_to_non_nullable
              as int?,
      daysUntilDue: freezed == daysUntilDue
          ? _value.daysUntilDue
          : daysUntilDue // ignore: cast_nullable_to_non_nullable
              as int?,
      kmUntilDue: freezed == kmUntilDue
          ? _value.kmUntilDue
          : kmUntilDue // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$MaintenanceStatusImpl implements _MaintenanceStatus {
  const _$MaintenanceStatusImpl(
      {required this.type,
      required this.isOverdue,
      required this.neverServiced,
      this.lastServiceDate,
      this.lastServiceKm,
      this.nextDueDate,
      this.nextDueKm,
      this.daysUntilDue,
      this.kmUntilDue});

  @override
  final MaintenanceType type;
  @override
  final bool isOverdue;
  @override
  final bool neverServiced;
  @override
  final DateTime? lastServiceDate;
  @override
  final int? lastServiceKm;
  @override
  final DateTime? nextDueDate;
  @override
  final int? nextDueKm;
  @override
  final int? daysUntilDue;
  @override
  final int? kmUntilDue;

  @override
  String toString() {
    return 'MaintenanceStatus(type: $type, isOverdue: $isOverdue, neverServiced: $neverServiced, lastServiceDate: $lastServiceDate, lastServiceKm: $lastServiceKm, nextDueDate: $nextDueDate, nextDueKm: $nextDueKm, daysUntilDue: $daysUntilDue, kmUntilDue: $kmUntilDue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceStatusImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isOverdue, isOverdue) ||
                other.isOverdue == isOverdue) &&
            (identical(other.neverServiced, neverServiced) ||
                other.neverServiced == neverServiced) &&
            (identical(other.lastServiceDate, lastServiceDate) ||
                other.lastServiceDate == lastServiceDate) &&
            (identical(other.lastServiceKm, lastServiceKm) ||
                other.lastServiceKm == lastServiceKm) &&
            (identical(other.nextDueDate, nextDueDate) ||
                other.nextDueDate == nextDueDate) &&
            (identical(other.nextDueKm, nextDueKm) ||
                other.nextDueKm == nextDueKm) &&
            (identical(other.daysUntilDue, daysUntilDue) ||
                other.daysUntilDue == daysUntilDue) &&
            (identical(other.kmUntilDue, kmUntilDue) ||
                other.kmUntilDue == kmUntilDue));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      isOverdue,
      neverServiced,
      lastServiceDate,
      lastServiceKm,
      nextDueDate,
      nextDueKm,
      daysUntilDue,
      kmUntilDue);

  /// Create a copy of MaintenanceStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceStatusImplCopyWith<_$MaintenanceStatusImpl> get copyWith =>
      __$$MaintenanceStatusImplCopyWithImpl<_$MaintenanceStatusImpl>(
          this, _$identity);
}

abstract class _MaintenanceStatus implements MaintenanceStatus {
  const factory _MaintenanceStatus(
      {required final MaintenanceType type,
      required final bool isOverdue,
      required final bool neverServiced,
      final DateTime? lastServiceDate,
      final int? lastServiceKm,
      final DateTime? nextDueDate,
      final int? nextDueKm,
      final int? daysUntilDue,
      final int? kmUntilDue}) = _$MaintenanceStatusImpl;

  @override
  MaintenanceType get type;
  @override
  bool get isOverdue;
  @override
  bool get neverServiced;
  @override
  DateTime? get lastServiceDate;
  @override
  int? get lastServiceKm;
  @override
  DateTime? get nextDueDate;
  @override
  int? get nextDueKm;
  @override
  int? get daysUntilDue;
  @override
  int? get kmUntilDue;

  /// Create a copy of MaintenanceStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceStatusImplCopyWith<_$MaintenanceStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
