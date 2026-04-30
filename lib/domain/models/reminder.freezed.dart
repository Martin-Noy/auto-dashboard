// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Reminder {
  int get id => throw _privateConstructorUsedError;
  int get vehicleId => throw _privateConstructorUsedError;
  int get maintenanceTypeId => throw _privateConstructorUsedError;
  int? get remindAtKm => throw _privateConstructorUsedError;
  DateTime? get remindAtDate => throw _privateConstructorUsedError;
  bool get isDismissed => throw _privateConstructorUsedError;
  int? get notificationId => throw _privateConstructorUsedError;

  /// Create a copy of Reminder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReminderCopyWith<Reminder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReminderCopyWith<$Res> {
  factory $ReminderCopyWith(Reminder value, $Res Function(Reminder) then) =
      _$ReminderCopyWithImpl<$Res, Reminder>;
  @useResult
  $Res call(
      {int id,
      int vehicleId,
      int maintenanceTypeId,
      int? remindAtKm,
      DateTime? remindAtDate,
      bool isDismissed,
      int? notificationId});
}

/// @nodoc
class _$ReminderCopyWithImpl<$Res, $Val extends Reminder>
    implements $ReminderCopyWith<$Res> {
  _$ReminderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Reminder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? maintenanceTypeId = null,
    Object? remindAtKm = freezed,
    Object? remindAtDate = freezed,
    Object? isDismissed = null,
    Object? notificationId = freezed,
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
      remindAtKm: freezed == remindAtKm
          ? _value.remindAtKm
          : remindAtKm // ignore: cast_nullable_to_non_nullable
              as int?,
      remindAtDate: freezed == remindAtDate
          ? _value.remindAtDate
          : remindAtDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isDismissed: null == isDismissed
          ? _value.isDismissed
          : isDismissed // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationId: freezed == notificationId
          ? _value.notificationId
          : notificationId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReminderImplCopyWith<$Res>
    implements $ReminderCopyWith<$Res> {
  factory _$$ReminderImplCopyWith(
          _$ReminderImpl value, $Res Function(_$ReminderImpl) then) =
      __$$ReminderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int vehicleId,
      int maintenanceTypeId,
      int? remindAtKm,
      DateTime? remindAtDate,
      bool isDismissed,
      int? notificationId});
}

/// @nodoc
class __$$ReminderImplCopyWithImpl<$Res>
    extends _$ReminderCopyWithImpl<$Res, _$ReminderImpl>
    implements _$$ReminderImplCopyWith<$Res> {
  __$$ReminderImplCopyWithImpl(
      _$ReminderImpl _value, $Res Function(_$ReminderImpl) _then)
      : super(_value, _then);

  /// Create a copy of Reminder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? maintenanceTypeId = null,
    Object? remindAtKm = freezed,
    Object? remindAtDate = freezed,
    Object? isDismissed = null,
    Object? notificationId = freezed,
  }) {
    return _then(_$ReminderImpl(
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
      remindAtKm: freezed == remindAtKm
          ? _value.remindAtKm
          : remindAtKm // ignore: cast_nullable_to_non_nullable
              as int?,
      remindAtDate: freezed == remindAtDate
          ? _value.remindAtDate
          : remindAtDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isDismissed: null == isDismissed
          ? _value.isDismissed
          : isDismissed // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationId: freezed == notificationId
          ? _value.notificationId
          : notificationId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$ReminderImpl implements _Reminder {
  const _$ReminderImpl(
      {required this.id,
      required this.vehicleId,
      required this.maintenanceTypeId,
      this.remindAtKm,
      this.remindAtDate,
      required this.isDismissed,
      this.notificationId});

  @override
  final int id;
  @override
  final int vehicleId;
  @override
  final int maintenanceTypeId;
  @override
  final int? remindAtKm;
  @override
  final DateTime? remindAtDate;
  @override
  final bool isDismissed;
  @override
  final int? notificationId;

  @override
  String toString() {
    return 'Reminder(id: $id, vehicleId: $vehicleId, maintenanceTypeId: $maintenanceTypeId, remindAtKm: $remindAtKm, remindAtDate: $remindAtDate, isDismissed: $isDismissed, notificationId: $notificationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReminderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.maintenanceTypeId, maintenanceTypeId) ||
                other.maintenanceTypeId == maintenanceTypeId) &&
            (identical(other.remindAtKm, remindAtKm) ||
                other.remindAtKm == remindAtKm) &&
            (identical(other.remindAtDate, remindAtDate) ||
                other.remindAtDate == remindAtDate) &&
            (identical(other.isDismissed, isDismissed) ||
                other.isDismissed == isDismissed) &&
            (identical(other.notificationId, notificationId) ||
                other.notificationId == notificationId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, vehicleId, maintenanceTypeId,
      remindAtKm, remindAtDate, isDismissed, notificationId);

  /// Create a copy of Reminder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReminderImplCopyWith<_$ReminderImpl> get copyWith =>
      __$$ReminderImplCopyWithImpl<_$ReminderImpl>(this, _$identity);
}

abstract class _Reminder implements Reminder {
  const factory _Reminder(
      {required final int id,
      required final int vehicleId,
      required final int maintenanceTypeId,
      final int? remindAtKm,
      final DateTime? remindAtDate,
      required final bool isDismissed,
      final int? notificationId}) = _$ReminderImpl;

  @override
  int get id;
  @override
  int get vehicleId;
  @override
  int get maintenanceTypeId;
  @override
  int? get remindAtKm;
  @override
  DateTime? get remindAtDate;
  @override
  bool get isDismissed;
  @override
  int? get notificationId;

  /// Create a copy of Reminder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReminderImplCopyWith<_$ReminderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
