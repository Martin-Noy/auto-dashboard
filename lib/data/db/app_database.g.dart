// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class Settings extends Table with TableInfo<Settings, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Settings(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _defaultCurrencyMeta =
      const VerificationMeta('defaultCurrency');
  late final GeneratedColumn<String> defaultCurrency = GeneratedColumn<String>(
      'default_currency', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT \'ARS\'',
      defaultValue: const CustomExpression('\'ARS\''));
  static const VerificationMeta _dateFormatMeta =
      const VerificationMeta('dateFormat');
  late final GeneratedColumn<String> dateFormat = GeneratedColumn<String>(
      'date_format', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT \'dd/MM/yyyy\'',
      defaultValue: const CustomExpression('\'dd/MM/yyyy\''));
  static const VerificationMeta _kmWarningThresholdMeta =
      const VerificationMeta('kmWarningThreshold');
  late final GeneratedColumn<int> kmWarningThreshold = GeneratedColumn<int>(
      'km_warning_threshold', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 500',
      defaultValue: const CustomExpression('500'));
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  late final GeneratedColumn<int> notificationsEnabled = GeneratedColumn<int>(
      'notifications_enabled', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 1',
      defaultValue: const CustomExpression('1'));
  static const VerificationMeta _daysBeforeDueMeta =
      const VerificationMeta('daysBeforeDue');
  late final GeneratedColumn<int> daysBeforeDue = GeneratedColumn<int>(
      'days_before_due', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 7',
      defaultValue: const CustomExpression('7'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        defaultCurrency,
        dateFormat,
        kmWarningThreshold,
        notificationsEnabled,
        daysBeforeDue
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(Insertable<SettingRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('default_currency')) {
      context.handle(
          _defaultCurrencyMeta,
          defaultCurrency.isAcceptableOrUnknown(
              data['default_currency']!, _defaultCurrencyMeta));
    }
    if (data.containsKey('date_format')) {
      context.handle(
          _dateFormatMeta,
          dateFormat.isAcceptableOrUnknown(
              data['date_format']!, _dateFormatMeta));
    }
    if (data.containsKey('km_warning_threshold')) {
      context.handle(
          _kmWarningThresholdMeta,
          kmWarningThreshold.isAcceptableOrUnknown(
              data['km_warning_threshold']!, _kmWarningThresholdMeta));
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
          _notificationsEnabledMeta,
          notificationsEnabled.isAcceptableOrUnknown(
              data['notifications_enabled']!, _notificationsEnabledMeta));
    }
    if (data.containsKey('days_before_due')) {
      context.handle(
          _daysBeforeDueMeta,
          daysBeforeDue.isAcceptableOrUnknown(
              data['days_before_due']!, _daysBeforeDueMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      defaultCurrency: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}default_currency'])!,
      dateFormat: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_format'])!,
      kmWarningThreshold: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}km_warning_threshold'])!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}notifications_enabled'])!,
      daysBeforeDue: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}days_before_due'])!,
    );
  }

  @override
  Settings createAlias(String alias) {
    return Settings(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final int id;
  final String defaultCurrency;
  final String dateFormat;
  final int kmWarningThreshold;

  /// TODO: product to confirm default (spec says 7)
  final int notificationsEnabled;
  final int daysBeforeDue;
  const SettingRow(
      {required this.id,
      required this.defaultCurrency,
      required this.dateFormat,
      required this.kmWarningThreshold,
      required this.notificationsEnabled,
      required this.daysBeforeDue});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['default_currency'] = Variable<String>(defaultCurrency);
    map['date_format'] = Variable<String>(dateFormat);
    map['km_warning_threshold'] = Variable<int>(kmWarningThreshold);
    map['notifications_enabled'] = Variable<int>(notificationsEnabled);
    map['days_before_due'] = Variable<int>(daysBeforeDue);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      defaultCurrency: Value(defaultCurrency),
      dateFormat: Value(dateFormat),
      kmWarningThreshold: Value(kmWarningThreshold),
      notificationsEnabled: Value(notificationsEnabled),
      daysBeforeDue: Value(daysBeforeDue),
    );
  }

  factory SettingRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      id: serializer.fromJson<int>(json['id']),
      defaultCurrency: serializer.fromJson<String>(json['default_currency']),
      dateFormat: serializer.fromJson<String>(json['date_format']),
      kmWarningThreshold:
          serializer.fromJson<int>(json['km_warning_threshold']),
      notificationsEnabled:
          serializer.fromJson<int>(json['notifications_enabled']),
      daysBeforeDue: serializer.fromJson<int>(json['days_before_due']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'default_currency': serializer.toJson<String>(defaultCurrency),
      'date_format': serializer.toJson<String>(dateFormat),
      'km_warning_threshold': serializer.toJson<int>(kmWarningThreshold),
      'notifications_enabled': serializer.toJson<int>(notificationsEnabled),
      'days_before_due': serializer.toJson<int>(daysBeforeDue),
    };
  }

  SettingRow copyWith(
          {int? id,
          String? defaultCurrency,
          String? dateFormat,
          int? kmWarningThreshold,
          int? notificationsEnabled,
          int? daysBeforeDue}) =>
      SettingRow(
        id: id ?? this.id,
        defaultCurrency: defaultCurrency ?? this.defaultCurrency,
        dateFormat: dateFormat ?? this.dateFormat,
        kmWarningThreshold: kmWarningThreshold ?? this.kmWarningThreshold,
        notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
        daysBeforeDue: daysBeforeDue ?? this.daysBeforeDue,
      );
  SettingRow copyWithCompanion(SettingsCompanion data) {
    return SettingRow(
      id: data.id.present ? data.id.value : this.id,
      defaultCurrency: data.defaultCurrency.present
          ? data.defaultCurrency.value
          : this.defaultCurrency,
      dateFormat:
          data.dateFormat.present ? data.dateFormat.value : this.dateFormat,
      kmWarningThreshold: data.kmWarningThreshold.present
          ? data.kmWarningThreshold.value
          : this.kmWarningThreshold,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      daysBeforeDue: data.daysBeforeDue.present
          ? data.daysBeforeDue.value
          : this.daysBeforeDue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('id: $id, ')
          ..write('defaultCurrency: $defaultCurrency, ')
          ..write('dateFormat: $dateFormat, ')
          ..write('kmWarningThreshold: $kmWarningThreshold, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('daysBeforeDue: $daysBeforeDue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, defaultCurrency, dateFormat,
      kmWarningThreshold, notificationsEnabled, daysBeforeDue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.id == this.id &&
          other.defaultCurrency == this.defaultCurrency &&
          other.dateFormat == this.dateFormat &&
          other.kmWarningThreshold == this.kmWarningThreshold &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.daysBeforeDue == this.daysBeforeDue);
}

class SettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<int> id;
  final Value<String> defaultCurrency;
  final Value<String> dateFormat;
  final Value<int> kmWarningThreshold;
  final Value<int> notificationsEnabled;
  final Value<int> daysBeforeDue;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.defaultCurrency = const Value.absent(),
    this.dateFormat = const Value.absent(),
    this.kmWarningThreshold = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.daysBeforeDue = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.defaultCurrency = const Value.absent(),
    this.dateFormat = const Value.absent(),
    this.kmWarningThreshold = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.daysBeforeDue = const Value.absent(),
  });
  static Insertable<SettingRow> custom({
    Expression<int>? id,
    Expression<String>? defaultCurrency,
    Expression<String>? dateFormat,
    Expression<int>? kmWarningThreshold,
    Expression<int>? notificationsEnabled,
    Expression<int>? daysBeforeDue,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (defaultCurrency != null) 'default_currency': defaultCurrency,
      if (dateFormat != null) 'date_format': dateFormat,
      if (kmWarningThreshold != null)
        'km_warning_threshold': kmWarningThreshold,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (daysBeforeDue != null) 'days_before_due': daysBeforeDue,
    });
  }

  SettingsCompanion copyWith(
      {Value<int>? id,
      Value<String>? defaultCurrency,
      Value<String>? dateFormat,
      Value<int>? kmWarningThreshold,
      Value<int>? notificationsEnabled,
      Value<int>? daysBeforeDue}) {
    return SettingsCompanion(
      id: id ?? this.id,
      defaultCurrency: defaultCurrency ?? this.defaultCurrency,
      dateFormat: dateFormat ?? this.dateFormat,
      kmWarningThreshold: kmWarningThreshold ?? this.kmWarningThreshold,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      daysBeforeDue: daysBeforeDue ?? this.daysBeforeDue,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (defaultCurrency.present) {
      map['default_currency'] = Variable<String>(defaultCurrency.value);
    }
    if (dateFormat.present) {
      map['date_format'] = Variable<String>(dateFormat.value);
    }
    if (kmWarningThreshold.present) {
      map['km_warning_threshold'] = Variable<int>(kmWarningThreshold.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<int>(notificationsEnabled.value);
    }
    if (daysBeforeDue.present) {
      map['days_before_due'] = Variable<int>(daysBeforeDue.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('defaultCurrency: $defaultCurrency, ')
          ..write('dateFormat: $dateFormat, ')
          ..write('kmWarningThreshold: $kmWarningThreshold, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('daysBeforeDue: $daysBeforeDue')
          ..write(')'))
        .toString();
  }
}

class Reminders extends Table with TableInfo<Reminders, ReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Reminders(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _vehicleIdMeta =
      const VerificationMeta('vehicleId');
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
      'vehicle_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES vehicles(id)');
  static const VerificationMeta _maintenanceTypeIdMeta =
      const VerificationMeta('maintenanceTypeId');
  late final GeneratedColumn<int> maintenanceTypeId = GeneratedColumn<int>(
      'maintenance_type_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES maintenance_types(id)');
  static const VerificationMeta _remindAtKmMeta =
      const VerificationMeta('remindAtKm');
  late final GeneratedColumn<int> remindAtKm = GeneratedColumn<int>(
      'remind_at_km', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _remindAtDateMeta =
      const VerificationMeta('remindAtDate');
  late final GeneratedColumn<int> remindAtDate = GeneratedColumn<int>(
      'remind_at_date', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _isDismissedMeta =
      const VerificationMeta('isDismissed');
  late final GeneratedColumn<int> isDismissed = GeneratedColumn<int>(
      'is_dismissed', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _notificationIdMeta =
      const VerificationMeta('notificationId');
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
      'notification_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        vehicleId,
        maintenanceTypeId,
        remindAtKm,
        remindAtDate,
        isDismissed,
        notificationId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(Insertable<ReminderRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta,
          vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('maintenance_type_id')) {
      context.handle(
          _maintenanceTypeIdMeta,
          maintenanceTypeId.isAcceptableOrUnknown(
              data['maintenance_type_id']!, _maintenanceTypeIdMeta));
    } else if (isInserting) {
      context.missing(_maintenanceTypeIdMeta);
    }
    if (data.containsKey('remind_at_km')) {
      context.handle(
          _remindAtKmMeta,
          remindAtKm.isAcceptableOrUnknown(
              data['remind_at_km']!, _remindAtKmMeta));
    }
    if (data.containsKey('remind_at_date')) {
      context.handle(
          _remindAtDateMeta,
          remindAtDate.isAcceptableOrUnknown(
              data['remind_at_date']!, _remindAtDateMeta));
    }
    if (data.containsKey('is_dismissed')) {
      context.handle(
          _isDismissedMeta,
          isDismissed.isAcceptableOrUnknown(
              data['is_dismissed']!, _isDismissedMeta));
    }
    if (data.containsKey('notification_id')) {
      context.handle(
          _notificationIdMeta,
          notificationId.isAcceptableOrUnknown(
              data['notification_id']!, _notificationIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      maintenanceTypeId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}maintenance_type_id'])!,
      remindAtKm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}remind_at_km']),
      remindAtDate: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}remind_at_date']),
      isDismissed: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}is_dismissed'])!,
      notificationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}notification_id']),
    );
  }

  @override
  Reminders createAlias(String alias) {
    return Reminders(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ReminderRow extends DataClass implements Insertable<ReminderRow> {
  final int id;
  final int vehicleId;
  final int maintenanceTypeId;
  final int? remindAtKm;
  final int? remindAtDate;
  final int isDismissed;
  final int? notificationId;
  const ReminderRow(
      {required this.id,
      required this.vehicleId,
      required this.maintenanceTypeId,
      this.remindAtKm,
      this.remindAtDate,
      required this.isDismissed,
      this.notificationId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['maintenance_type_id'] = Variable<int>(maintenanceTypeId);
    if (!nullToAbsent || remindAtKm != null) {
      map['remind_at_km'] = Variable<int>(remindAtKm);
    }
    if (!nullToAbsent || remindAtDate != null) {
      map['remind_at_date'] = Variable<int>(remindAtDate);
    }
    map['is_dismissed'] = Variable<int>(isDismissed);
    if (!nullToAbsent || notificationId != null) {
      map['notification_id'] = Variable<int>(notificationId);
    }
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      maintenanceTypeId: Value(maintenanceTypeId),
      remindAtKm: remindAtKm == null && nullToAbsent
          ? const Value.absent()
          : Value(remindAtKm),
      remindAtDate: remindAtDate == null && nullToAbsent
          ? const Value.absent()
          : Value(remindAtDate),
      isDismissed: Value(isDismissed),
      notificationId: notificationId == null && nullToAbsent
          ? const Value.absent()
          : Value(notificationId),
    );
  }

  factory ReminderRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderRow(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicle_id']),
      maintenanceTypeId: serializer.fromJson<int>(json['maintenance_type_id']),
      remindAtKm: serializer.fromJson<int?>(json['remind_at_km']),
      remindAtDate: serializer.fromJson<int?>(json['remind_at_date']),
      isDismissed: serializer.fromJson<int>(json['is_dismissed']),
      notificationId: serializer.fromJson<int?>(json['notification_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicle_id': serializer.toJson<int>(vehicleId),
      'maintenance_type_id': serializer.toJson<int>(maintenanceTypeId),
      'remind_at_km': serializer.toJson<int?>(remindAtKm),
      'remind_at_date': serializer.toJson<int?>(remindAtDate),
      'is_dismissed': serializer.toJson<int>(isDismissed),
      'notification_id': serializer.toJson<int?>(notificationId),
    };
  }

  ReminderRow copyWith(
          {int? id,
          int? vehicleId,
          int? maintenanceTypeId,
          Value<int?> remindAtKm = const Value.absent(),
          Value<int?> remindAtDate = const Value.absent(),
          int? isDismissed,
          Value<int?> notificationId = const Value.absent()}) =>
      ReminderRow(
        id: id ?? this.id,
        vehicleId: vehicleId ?? this.vehicleId,
        maintenanceTypeId: maintenanceTypeId ?? this.maintenanceTypeId,
        remindAtKm: remindAtKm.present ? remindAtKm.value : this.remindAtKm,
        remindAtDate:
            remindAtDate.present ? remindAtDate.value : this.remindAtDate,
        isDismissed: isDismissed ?? this.isDismissed,
        notificationId:
            notificationId.present ? notificationId.value : this.notificationId,
      );
  ReminderRow copyWithCompanion(RemindersCompanion data) {
    return ReminderRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      maintenanceTypeId: data.maintenanceTypeId.present
          ? data.maintenanceTypeId.value
          : this.maintenanceTypeId,
      remindAtKm:
          data.remindAtKm.present ? data.remindAtKm.value : this.remindAtKm,
      remindAtDate: data.remindAtDate.present
          ? data.remindAtDate.value
          : this.remindAtDate,
      isDismissed:
          data.isDismissed.present ? data.isDismissed.value : this.isDismissed,
      notificationId: data.notificationId.present
          ? data.notificationId.value
          : this.notificationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('maintenanceTypeId: $maintenanceTypeId, ')
          ..write('remindAtKm: $remindAtKm, ')
          ..write('remindAtDate: $remindAtDate, ')
          ..write('isDismissed: $isDismissed, ')
          ..write('notificationId: $notificationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, maintenanceTypeId, remindAtKm,
      remindAtDate, isDismissed, notificationId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.maintenanceTypeId == this.maintenanceTypeId &&
          other.remindAtKm == this.remindAtKm &&
          other.remindAtDate == this.remindAtDate &&
          other.isDismissed == this.isDismissed &&
          other.notificationId == this.notificationId);
}

class RemindersCompanion extends UpdateCompanion<ReminderRow> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<int> maintenanceTypeId;
  final Value<int?> remindAtKm;
  final Value<int?> remindAtDate;
  final Value<int> isDismissed;
  final Value<int?> notificationId;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.maintenanceTypeId = const Value.absent(),
    this.remindAtKm = const Value.absent(),
    this.remindAtDate = const Value.absent(),
    this.isDismissed = const Value.absent(),
    this.notificationId = const Value.absent(),
  });
  RemindersCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required int maintenanceTypeId,
    this.remindAtKm = const Value.absent(),
    this.remindAtDate = const Value.absent(),
    this.isDismissed = const Value.absent(),
    this.notificationId = const Value.absent(),
  })  : vehicleId = Value(vehicleId),
        maintenanceTypeId = Value(maintenanceTypeId);
  static Insertable<ReminderRow> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<int>? maintenanceTypeId,
    Expression<int>? remindAtKm,
    Expression<int>? remindAtDate,
    Expression<int>? isDismissed,
    Expression<int>? notificationId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (maintenanceTypeId != null) 'maintenance_type_id': maintenanceTypeId,
      if (remindAtKm != null) 'remind_at_km': remindAtKm,
      if (remindAtDate != null) 'remind_at_date': remindAtDate,
      if (isDismissed != null) 'is_dismissed': isDismissed,
      if (notificationId != null) 'notification_id': notificationId,
    });
  }

  RemindersCompanion copyWith(
      {Value<int>? id,
      Value<int>? vehicleId,
      Value<int>? maintenanceTypeId,
      Value<int?>? remindAtKm,
      Value<int?>? remindAtDate,
      Value<int>? isDismissed,
      Value<int?>? notificationId}) {
    return RemindersCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      maintenanceTypeId: maintenanceTypeId ?? this.maintenanceTypeId,
      remindAtKm: remindAtKm ?? this.remindAtKm,
      remindAtDate: remindAtDate ?? this.remindAtDate,
      isDismissed: isDismissed ?? this.isDismissed,
      notificationId: notificationId ?? this.notificationId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (maintenanceTypeId.present) {
      map['maintenance_type_id'] = Variable<int>(maintenanceTypeId.value);
    }
    if (remindAtKm.present) {
      map['remind_at_km'] = Variable<int>(remindAtKm.value);
    }
    if (remindAtDate.present) {
      map['remind_at_date'] = Variable<int>(remindAtDate.value);
    }
    if (isDismissed.present) {
      map['is_dismissed'] = Variable<int>(isDismissed.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('maintenanceTypeId: $maintenanceTypeId, ')
          ..write('remindAtKm: $remindAtKm, ')
          ..write('remindAtDate: $remindAtDate, ')
          ..write('isDismissed: $isDismissed, ')
          ..write('notificationId: $notificationId')
          ..write(')'))
        .toString();
  }
}

class IntervalOverrides extends Table
    with TableInfo<IntervalOverrides, IntervalOverrideRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  IntervalOverrides(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _vehicleIdMeta =
      const VerificationMeta('vehicleId');
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
      'vehicle_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES vehicles(id)');
  static const VerificationMeta _maintenanceTypeIdMeta =
      const VerificationMeta('maintenanceTypeId');
  late final GeneratedColumn<int> maintenanceTypeId = GeneratedColumn<int>(
      'maintenance_type_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES maintenance_types(id)');
  static const VerificationMeta _intervalKmMeta =
      const VerificationMeta('intervalKm');
  late final GeneratedColumn<int> intervalKm = GeneratedColumn<int>(
      'interval_km', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _intervalMonthsMeta =
      const VerificationMeta('intervalMonths');
  late final GeneratedColumn<int> intervalMonths = GeneratedColumn<int>(
      'interval_months', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns =>
      [id, vehicleId, maintenanceTypeId, intervalKm, intervalMonths];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'interval_overrides';
  @override
  VerificationContext validateIntegrity(
      Insertable<IntervalOverrideRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta,
          vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('maintenance_type_id')) {
      context.handle(
          _maintenanceTypeIdMeta,
          maintenanceTypeId.isAcceptableOrUnknown(
              data['maintenance_type_id']!, _maintenanceTypeIdMeta));
    } else if (isInserting) {
      context.missing(_maintenanceTypeIdMeta);
    }
    if (data.containsKey('interval_km')) {
      context.handle(
          _intervalKmMeta,
          intervalKm.isAcceptableOrUnknown(
              data['interval_km']!, _intervalKmMeta));
    } else if (isInserting) {
      context.missing(_intervalKmMeta);
    }
    if (data.containsKey('interval_months')) {
      context.handle(
          _intervalMonthsMeta,
          intervalMonths.isAcceptableOrUnknown(
              data['interval_months']!, _intervalMonthsMeta));
    } else if (isInserting) {
      context.missing(_intervalMonthsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {vehicleId, maintenanceTypeId},
      ];
  @override
  IntervalOverrideRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IntervalOverrideRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      maintenanceTypeId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}maintenance_type_id'])!,
      intervalKm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}interval_km'])!,
      intervalMonths: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}interval_months'])!,
    );
  }

  @override
  IntervalOverrides createAlias(String alias) {
    return IntervalOverrides(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints =>
      const ['UNIQUE(vehicle_id, maintenance_type_id)'];
  @override
  bool get dontWriteConstraints => true;
}

class IntervalOverrideRow extends DataClass
    implements Insertable<IntervalOverrideRow> {
  final int id;
  final int vehicleId;
  final int maintenanceTypeId;
  final int intervalKm;
  final int intervalMonths;
  const IntervalOverrideRow(
      {required this.id,
      required this.vehicleId,
      required this.maintenanceTypeId,
      required this.intervalKm,
      required this.intervalMonths});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['maintenance_type_id'] = Variable<int>(maintenanceTypeId);
    map['interval_km'] = Variable<int>(intervalKm);
    map['interval_months'] = Variable<int>(intervalMonths);
    return map;
  }

  IntervalOverridesCompanion toCompanion(bool nullToAbsent) {
    return IntervalOverridesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      maintenanceTypeId: Value(maintenanceTypeId),
      intervalKm: Value(intervalKm),
      intervalMonths: Value(intervalMonths),
    );
  }

  factory IntervalOverrideRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IntervalOverrideRow(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicle_id']),
      maintenanceTypeId: serializer.fromJson<int>(json['maintenance_type_id']),
      intervalKm: serializer.fromJson<int>(json['interval_km']),
      intervalMonths: serializer.fromJson<int>(json['interval_months']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicle_id': serializer.toJson<int>(vehicleId),
      'maintenance_type_id': serializer.toJson<int>(maintenanceTypeId),
      'interval_km': serializer.toJson<int>(intervalKm),
      'interval_months': serializer.toJson<int>(intervalMonths),
    };
  }

  IntervalOverrideRow copyWith(
          {int? id,
          int? vehicleId,
          int? maintenanceTypeId,
          int? intervalKm,
          int? intervalMonths}) =>
      IntervalOverrideRow(
        id: id ?? this.id,
        vehicleId: vehicleId ?? this.vehicleId,
        maintenanceTypeId: maintenanceTypeId ?? this.maintenanceTypeId,
        intervalKm: intervalKm ?? this.intervalKm,
        intervalMonths: intervalMonths ?? this.intervalMonths,
      );
  IntervalOverrideRow copyWithCompanion(IntervalOverridesCompanion data) {
    return IntervalOverrideRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      maintenanceTypeId: data.maintenanceTypeId.present
          ? data.maintenanceTypeId.value
          : this.maintenanceTypeId,
      intervalKm:
          data.intervalKm.present ? data.intervalKm.value : this.intervalKm,
      intervalMonths: data.intervalMonths.present
          ? data.intervalMonths.value
          : this.intervalMonths,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IntervalOverrideRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('maintenanceTypeId: $maintenanceTypeId, ')
          ..write('intervalKm: $intervalKm, ')
          ..write('intervalMonths: $intervalMonths')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, vehicleId, maintenanceTypeId, intervalKm, intervalMonths);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IntervalOverrideRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.maintenanceTypeId == this.maintenanceTypeId &&
          other.intervalKm == this.intervalKm &&
          other.intervalMonths == this.intervalMonths);
}

class IntervalOverridesCompanion extends UpdateCompanion<IntervalOverrideRow> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<int> maintenanceTypeId;
  final Value<int> intervalKm;
  final Value<int> intervalMonths;
  const IntervalOverridesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.maintenanceTypeId = const Value.absent(),
    this.intervalKm = const Value.absent(),
    this.intervalMonths = const Value.absent(),
  });
  IntervalOverridesCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required int maintenanceTypeId,
    required int intervalKm,
    required int intervalMonths,
  })  : vehicleId = Value(vehicleId),
        maintenanceTypeId = Value(maintenanceTypeId),
        intervalKm = Value(intervalKm),
        intervalMonths = Value(intervalMonths);
  static Insertable<IntervalOverrideRow> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<int>? maintenanceTypeId,
    Expression<int>? intervalKm,
    Expression<int>? intervalMonths,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (maintenanceTypeId != null) 'maintenance_type_id': maintenanceTypeId,
      if (intervalKm != null) 'interval_km': intervalKm,
      if (intervalMonths != null) 'interval_months': intervalMonths,
    });
  }

  IntervalOverridesCompanion copyWith(
      {Value<int>? id,
      Value<int>? vehicleId,
      Value<int>? maintenanceTypeId,
      Value<int>? intervalKm,
      Value<int>? intervalMonths}) {
    return IntervalOverridesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      maintenanceTypeId: maintenanceTypeId ?? this.maintenanceTypeId,
      intervalKm: intervalKm ?? this.intervalKm,
      intervalMonths: intervalMonths ?? this.intervalMonths,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (maintenanceTypeId.present) {
      map['maintenance_type_id'] = Variable<int>(maintenanceTypeId.value);
    }
    if (intervalKm.present) {
      map['interval_km'] = Variable<int>(intervalKm.value);
    }
    if (intervalMonths.present) {
      map['interval_months'] = Variable<int>(intervalMonths.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IntervalOverridesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('maintenanceTypeId: $maintenanceTypeId, ')
          ..write('intervalKm: $intervalKm, ')
          ..write('intervalMonths: $intervalMonths')
          ..write(')'))
        .toString();
  }
}

class ServiceRecords extends Table
    with TableInfo<ServiceRecords, ServiceRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ServiceRecords(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _vehicleIdMeta =
      const VerificationMeta('vehicleId');
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
      'vehicle_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES vehicles(id)');
  static const VerificationMeta _maintenanceTypeIdMeta =
      const VerificationMeta('maintenanceTypeId');
  late final GeneratedColumn<int> maintenanceTypeId = GeneratedColumn<int>(
      'maintenance_type_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES maintenance_types(id)');
  static const VerificationMeta _serviceDateMeta =
      const VerificationMeta('serviceDate');
  late final GeneratedColumn<int> serviceDate = GeneratedColumn<int>(
      'service_date', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _kmAtServiceMeta =
      const VerificationMeta('kmAtService');
  late final GeneratedColumn<int> kmAtService = GeneratedColumn<int>(
      'km_at_service', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
      'cost', aliasedName, true,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      $customConstraints: '');
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: '');
  @override
  List<GeneratedColumn> get $columns =>
      [id, vehicleId, maintenanceTypeId, serviceDate, kmAtService, cost, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_records';
  @override
  VerificationContext validateIntegrity(Insertable<ServiceRecordRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta,
          vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('maintenance_type_id')) {
      context.handle(
          _maintenanceTypeIdMeta,
          maintenanceTypeId.isAcceptableOrUnknown(
              data['maintenance_type_id']!, _maintenanceTypeIdMeta));
    } else if (isInserting) {
      context.missing(_maintenanceTypeIdMeta);
    }
    if (data.containsKey('service_date')) {
      context.handle(
          _serviceDateMeta,
          serviceDate.isAcceptableOrUnknown(
              data['service_date']!, _serviceDateMeta));
    } else if (isInserting) {
      context.missing(_serviceDateMeta);
    }
    if (data.containsKey('km_at_service')) {
      context.handle(
          _kmAtServiceMeta,
          kmAtService.isAcceptableOrUnknown(
              data['km_at_service']!, _kmAtServiceMeta));
    } else if (isInserting) {
      context.missing(_kmAtServiceMeta);
    }
    if (data.containsKey('cost')) {
      context.handle(
          _costMeta, cost.isAcceptableOrUnknown(data['cost']!, _costMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceRecordRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      maintenanceTypeId: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}maintenance_type_id'])!,
      serviceDate: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}service_date'])!,
      kmAtService: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}km_at_service'])!,
      cost: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}cost']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  ServiceRecords createAlias(String alias) {
    return ServiceRecords(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ServiceRecordRow extends DataClass
    implements Insertable<ServiceRecordRow> {
  final int id;
  final int vehicleId;
  final int maintenanceTypeId;
  final int serviceDate;
  final int kmAtService;
  final double? cost;
  final String? notes;
  const ServiceRecordRow(
      {required this.id,
      required this.vehicleId,
      required this.maintenanceTypeId,
      required this.serviceDate,
      required this.kmAtService,
      this.cost,
      this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['maintenance_type_id'] = Variable<int>(maintenanceTypeId);
    map['service_date'] = Variable<int>(serviceDate);
    map['km_at_service'] = Variable<int>(kmAtService);
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  ServiceRecordsCompanion toCompanion(bool nullToAbsent) {
    return ServiceRecordsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      maintenanceTypeId: Value(maintenanceTypeId),
      serviceDate: Value(serviceDate),
      kmAtService: Value(kmAtService),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory ServiceRecordRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceRecordRow(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicle_id']),
      maintenanceTypeId: serializer.fromJson<int>(json['maintenance_type_id']),
      serviceDate: serializer.fromJson<int>(json['service_date']),
      kmAtService: serializer.fromJson<int>(json['km_at_service']),
      cost: serializer.fromJson<double?>(json['cost']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicle_id': serializer.toJson<int>(vehicleId),
      'maintenance_type_id': serializer.toJson<int>(maintenanceTypeId),
      'service_date': serializer.toJson<int>(serviceDate),
      'km_at_service': serializer.toJson<int>(kmAtService),
      'cost': serializer.toJson<double?>(cost),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  ServiceRecordRow copyWith(
          {int? id,
          int? vehicleId,
          int? maintenanceTypeId,
          int? serviceDate,
          int? kmAtService,
          Value<double?> cost = const Value.absent(),
          Value<String?> notes = const Value.absent()}) =>
      ServiceRecordRow(
        id: id ?? this.id,
        vehicleId: vehicleId ?? this.vehicleId,
        maintenanceTypeId: maintenanceTypeId ?? this.maintenanceTypeId,
        serviceDate: serviceDate ?? this.serviceDate,
        kmAtService: kmAtService ?? this.kmAtService,
        cost: cost.present ? cost.value : this.cost,
        notes: notes.present ? notes.value : this.notes,
      );
  ServiceRecordRow copyWithCompanion(ServiceRecordsCompanion data) {
    return ServiceRecordRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      maintenanceTypeId: data.maintenanceTypeId.present
          ? data.maintenanceTypeId.value
          : this.maintenanceTypeId,
      serviceDate:
          data.serviceDate.present ? data.serviceDate.value : this.serviceDate,
      kmAtService:
          data.kmAtService.present ? data.kmAtService.value : this.kmAtService,
      cost: data.cost.present ? data.cost.value : this.cost,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceRecordRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('maintenanceTypeId: $maintenanceTypeId, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('kmAtService: $kmAtService, ')
          ..write('cost: $cost, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, vehicleId, maintenanceTypeId, serviceDate, kmAtService, cost, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceRecordRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.maintenanceTypeId == this.maintenanceTypeId &&
          other.serviceDate == this.serviceDate &&
          other.kmAtService == this.kmAtService &&
          other.cost == this.cost &&
          other.notes == this.notes);
}

class ServiceRecordsCompanion extends UpdateCompanion<ServiceRecordRow> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<int> maintenanceTypeId;
  final Value<int> serviceDate;
  final Value<int> kmAtService;
  final Value<double?> cost;
  final Value<String?> notes;
  const ServiceRecordsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.maintenanceTypeId = const Value.absent(),
    this.serviceDate = const Value.absent(),
    this.kmAtService = const Value.absent(),
    this.cost = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ServiceRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required int maintenanceTypeId,
    required int serviceDate,
    required int kmAtService,
    this.cost = const Value.absent(),
    this.notes = const Value.absent(),
  })  : vehicleId = Value(vehicleId),
        maintenanceTypeId = Value(maintenanceTypeId),
        serviceDate = Value(serviceDate),
        kmAtService = Value(kmAtService);
  static Insertable<ServiceRecordRow> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<int>? maintenanceTypeId,
    Expression<int>? serviceDate,
    Expression<int>? kmAtService,
    Expression<double>? cost,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (maintenanceTypeId != null) 'maintenance_type_id': maintenanceTypeId,
      if (serviceDate != null) 'service_date': serviceDate,
      if (kmAtService != null) 'km_at_service': kmAtService,
      if (cost != null) 'cost': cost,
      if (notes != null) 'notes': notes,
    });
  }

  ServiceRecordsCompanion copyWith(
      {Value<int>? id,
      Value<int>? vehicleId,
      Value<int>? maintenanceTypeId,
      Value<int>? serviceDate,
      Value<int>? kmAtService,
      Value<double?>? cost,
      Value<String?>? notes}) {
    return ServiceRecordsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      maintenanceTypeId: maintenanceTypeId ?? this.maintenanceTypeId,
      serviceDate: serviceDate ?? this.serviceDate,
      kmAtService: kmAtService ?? this.kmAtService,
      cost: cost ?? this.cost,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (maintenanceTypeId.present) {
      map['maintenance_type_id'] = Variable<int>(maintenanceTypeId.value);
    }
    if (serviceDate.present) {
      map['service_date'] = Variable<int>(serviceDate.value);
    }
    if (kmAtService.present) {
      map['km_at_service'] = Variable<int>(kmAtService.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceRecordsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('maintenanceTypeId: $maintenanceTypeId, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('kmAtService: $kmAtService, ')
          ..write('cost: $cost, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class MaintenanceTypes extends Table
    with TableInfo<MaintenanceTypes, MaintenanceTypeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MaintenanceTypes(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
      'code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE');
  static const VerificationMeta _nameEsMeta = const VerificationMeta('nameEs');
  late final GeneratedColumn<String> nameEs = GeneratedColumn<String>(
      'name_es', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _defaultIntervalKmMeta =
      const VerificationMeta('defaultIntervalKm');
  late final GeneratedColumn<int> defaultIntervalKm = GeneratedColumn<int>(
      'default_interval_km', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _defaultIntervalMonthsMeta =
      const VerificationMeta('defaultIntervalMonths');
  late final GeneratedColumn<int> defaultIntervalMonths = GeneratedColumn<int>(
      'default_interval_months', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns =>
      [id, code, nameEs, defaultIntervalKm, defaultIntervalMonths];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_types';
  @override
  VerificationContext validateIntegrity(Insertable<MaintenanceTypeRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
          _codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name_es')) {
      context.handle(_nameEsMeta,
          nameEs.isAcceptableOrUnknown(data['name_es']!, _nameEsMeta));
    } else if (isInserting) {
      context.missing(_nameEsMeta);
    }
    if (data.containsKey('default_interval_km')) {
      context.handle(
          _defaultIntervalKmMeta,
          defaultIntervalKm.isAcceptableOrUnknown(
              data['default_interval_km']!, _defaultIntervalKmMeta));
    } else if (isInserting) {
      context.missing(_defaultIntervalKmMeta);
    }
    if (data.containsKey('default_interval_months')) {
      context.handle(
          _defaultIntervalMonthsMeta,
          defaultIntervalMonths.isAcceptableOrUnknown(
              data['default_interval_months']!, _defaultIntervalMonthsMeta));
    } else if (isInserting) {
      context.missing(_defaultIntervalMonthsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaintenanceTypeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceTypeRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      code: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      nameEs: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_es'])!,
      defaultIntervalKm: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}default_interval_km'])!,
      defaultIntervalMonths: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}default_interval_months'])!,
    );
  }

  @override
  MaintenanceTypes createAlias(String alias) {
    return MaintenanceTypes(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class MaintenanceTypeRow extends DataClass
    implements Insertable<MaintenanceTypeRow> {
  final int id;
  final String code;
  final String nameEs;
  final int defaultIntervalKm;
  final int defaultIntervalMonths;
  const MaintenanceTypeRow(
      {required this.id,
      required this.code,
      required this.nameEs,
      required this.defaultIntervalKm,
      required this.defaultIntervalMonths});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name_es'] = Variable<String>(nameEs);
    map['default_interval_km'] = Variable<int>(defaultIntervalKm);
    map['default_interval_months'] = Variable<int>(defaultIntervalMonths);
    return map;
  }

  MaintenanceTypesCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceTypesCompanion(
      id: Value(id),
      code: Value(code),
      nameEs: Value(nameEs),
      defaultIntervalKm: Value(defaultIntervalKm),
      defaultIntervalMonths: Value(defaultIntervalMonths),
    );
  }

  factory MaintenanceTypeRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceTypeRow(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      nameEs: serializer.fromJson<String>(json['name_es']),
      defaultIntervalKm: serializer.fromJson<int>(json['default_interval_km']),
      defaultIntervalMonths:
          serializer.fromJson<int>(json['default_interval_months']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name_es': serializer.toJson<String>(nameEs),
      'default_interval_km': serializer.toJson<int>(defaultIntervalKm),
      'default_interval_months': serializer.toJson<int>(defaultIntervalMonths),
    };
  }

  MaintenanceTypeRow copyWith(
          {int? id,
          String? code,
          String? nameEs,
          int? defaultIntervalKm,
          int? defaultIntervalMonths}) =>
      MaintenanceTypeRow(
        id: id ?? this.id,
        code: code ?? this.code,
        nameEs: nameEs ?? this.nameEs,
        defaultIntervalKm: defaultIntervalKm ?? this.defaultIntervalKm,
        defaultIntervalMonths:
            defaultIntervalMonths ?? this.defaultIntervalMonths,
      );
  MaintenanceTypeRow copyWithCompanion(MaintenanceTypesCompanion data) {
    return MaintenanceTypeRow(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      nameEs: data.nameEs.present ? data.nameEs.value : this.nameEs,
      defaultIntervalKm: data.defaultIntervalKm.present
          ? data.defaultIntervalKm.value
          : this.defaultIntervalKm,
      defaultIntervalMonths: data.defaultIntervalMonths.present
          ? data.defaultIntervalMonths.value
          : this.defaultIntervalMonths,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceTypeRow(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('nameEs: $nameEs, ')
          ..write('defaultIntervalKm: $defaultIntervalKm, ')
          ..write('defaultIntervalMonths: $defaultIntervalMonths')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, code, nameEs, defaultIntervalKm, defaultIntervalMonths);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceTypeRow &&
          other.id == this.id &&
          other.code == this.code &&
          other.nameEs == this.nameEs &&
          other.defaultIntervalKm == this.defaultIntervalKm &&
          other.defaultIntervalMonths == this.defaultIntervalMonths);
}

class MaintenanceTypesCompanion extends UpdateCompanion<MaintenanceTypeRow> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> nameEs;
  final Value<int> defaultIntervalKm;
  final Value<int> defaultIntervalMonths;
  const MaintenanceTypesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.nameEs = const Value.absent(),
    this.defaultIntervalKm = const Value.absent(),
    this.defaultIntervalMonths = const Value.absent(),
  });
  MaintenanceTypesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String nameEs,
    required int defaultIntervalKm,
    required int defaultIntervalMonths,
  })  : code = Value(code),
        nameEs = Value(nameEs),
        defaultIntervalKm = Value(defaultIntervalKm),
        defaultIntervalMonths = Value(defaultIntervalMonths);
  static Insertable<MaintenanceTypeRow> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? nameEs,
    Expression<int>? defaultIntervalKm,
    Expression<int>? defaultIntervalMonths,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (nameEs != null) 'name_es': nameEs,
      if (defaultIntervalKm != null) 'default_interval_km': defaultIntervalKm,
      if (defaultIntervalMonths != null)
        'default_interval_months': defaultIntervalMonths,
    });
  }

  MaintenanceTypesCompanion copyWith(
      {Value<int>? id,
      Value<String>? code,
      Value<String>? nameEs,
      Value<int>? defaultIntervalKm,
      Value<int>? defaultIntervalMonths}) {
    return MaintenanceTypesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      nameEs: nameEs ?? this.nameEs,
      defaultIntervalKm: defaultIntervalKm ?? this.defaultIntervalKm,
      defaultIntervalMonths:
          defaultIntervalMonths ?? this.defaultIntervalMonths,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (nameEs.present) {
      map['name_es'] = Variable<String>(nameEs.value);
    }
    if (defaultIntervalKm.present) {
      map['default_interval_km'] = Variable<int>(defaultIntervalKm.value);
    }
    if (defaultIntervalMonths.present) {
      map['default_interval_months'] =
          Variable<int>(defaultIntervalMonths.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceTypesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('nameEs: $nameEs, ')
          ..write('defaultIntervalKm: $defaultIntervalKm, ')
          ..write('defaultIntervalMonths: $defaultIntervalMonths')
          ..write(')'))
        .toString();
  }
}

class Vehicles extends Table with TableInfo<Vehicles, VehicleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Vehicles(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT');
  static const VerificationMeta _makeMeta = const VerificationMeta('make');
  late final GeneratedColumn<String> make = GeneratedColumn<String>(
      'make', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
      'model', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
      'year', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _fuelTypeMeta =
      const VerificationMeta('fuelType');
  late final GeneratedColumn<String> fuelType = GeneratedColumn<String>(
      'fuel_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _hasGncMeta = const VerificationMeta('hasGnc');
  late final GeneratedColumn<int> hasGnc = GeneratedColumn<int>(
      'has_gnc', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL DEFAULT 0',
      defaultValue: const CustomExpression('0'));
  static const VerificationMeta _currentKmMeta =
      const VerificationMeta('currentKm');
  late final GeneratedColumn<int> currentKm = GeneratedColumn<int>(
      'current_km', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _lastKmUpdateAtMeta =
      const VerificationMeta('lastKmUpdateAt');
  late final GeneratedColumn<int> lastKmUpdateAt = GeneratedColumn<int>(
      'last_km_update_at', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL');
  @override
  List<GeneratedColumn> get $columns => [
        id,
        make,
        model,
        year,
        fuelType,
        hasGnc,
        currentKm,
        lastKmUpdateAt,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(Insertable<VehicleRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('make')) {
      context.handle(
          _makeMeta, make.isAcceptableOrUnknown(data['make']!, _makeMeta));
    } else if (isInserting) {
      context.missing(_makeMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
          _modelMeta, model.isAcceptableOrUnknown(data['model']!, _modelMeta));
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
          _yearMeta, year.isAcceptableOrUnknown(data['year']!, _yearMeta));
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('fuel_type')) {
      context.handle(_fuelTypeMeta,
          fuelType.isAcceptableOrUnknown(data['fuel_type']!, _fuelTypeMeta));
    } else if (isInserting) {
      context.missing(_fuelTypeMeta);
    }
    if (data.containsKey('has_gnc')) {
      context.handle(_hasGncMeta,
          hasGnc.isAcceptableOrUnknown(data['has_gnc']!, _hasGncMeta));
    }
    if (data.containsKey('current_km')) {
      context.handle(_currentKmMeta,
          currentKm.isAcceptableOrUnknown(data['current_km']!, _currentKmMeta));
    } else if (isInserting) {
      context.missing(_currentKmMeta);
    }
    if (data.containsKey('last_km_update_at')) {
      context.handle(
          _lastKmUpdateAtMeta,
          lastKmUpdateAt.isAcceptableOrUnknown(
              data['last_km_update_at']!, _lastKmUpdateAtMeta));
    } else if (isInserting) {
      context.missing(_lastKmUpdateAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      make: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}make'])!,
      model: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model'])!,
      year: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}year'])!,
      fuelType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fuel_type'])!,
      hasGnc: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}has_gnc'])!,
      currentKm: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_km'])!,
      lastKmUpdateAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_km_update_at'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  Vehicles createAlias(String alias) {
    return Vehicles(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class VehicleRow extends DataClass implements Insertable<VehicleRow> {
  final int id;
  final String make;
  final String model;
  final int year;
  final String fuelType;
  final int hasGnc;
  final int currentKm;
  final int lastKmUpdateAt;
  final int createdAt;
  const VehicleRow(
      {required this.id,
      required this.make,
      required this.model,
      required this.year,
      required this.fuelType,
      required this.hasGnc,
      required this.currentKm,
      required this.lastKmUpdateAt,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['make'] = Variable<String>(make);
    map['model'] = Variable<String>(model);
    map['year'] = Variable<int>(year);
    map['fuel_type'] = Variable<String>(fuelType);
    map['has_gnc'] = Variable<int>(hasGnc);
    map['current_km'] = Variable<int>(currentKm);
    map['last_km_update_at'] = Variable<int>(lastKmUpdateAt);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      make: Value(make),
      model: Value(model),
      year: Value(year),
      fuelType: Value(fuelType),
      hasGnc: Value(hasGnc),
      currentKm: Value(currentKm),
      lastKmUpdateAt: Value(lastKmUpdateAt),
      createdAt: Value(createdAt),
    );
  }

  factory VehicleRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleRow(
      id: serializer.fromJson<int>(json['id']),
      make: serializer.fromJson<String>(json['make']),
      model: serializer.fromJson<String>(json['model']),
      year: serializer.fromJson<int>(json['year']),
      fuelType: serializer.fromJson<String>(json['fuel_type']),
      hasGnc: serializer.fromJson<int>(json['has_gnc']),
      currentKm: serializer.fromJson<int>(json['current_km']),
      lastKmUpdateAt: serializer.fromJson<int>(json['last_km_update_at']),
      createdAt: serializer.fromJson<int>(json['created_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'make': serializer.toJson<String>(make),
      'model': serializer.toJson<String>(model),
      'year': serializer.toJson<int>(year),
      'fuel_type': serializer.toJson<String>(fuelType),
      'has_gnc': serializer.toJson<int>(hasGnc),
      'current_km': serializer.toJson<int>(currentKm),
      'last_km_update_at': serializer.toJson<int>(lastKmUpdateAt),
      'created_at': serializer.toJson<int>(createdAt),
    };
  }

  VehicleRow copyWith(
          {int? id,
          String? make,
          String? model,
          int? year,
          String? fuelType,
          int? hasGnc,
          int? currentKm,
          int? lastKmUpdateAt,
          int? createdAt}) =>
      VehicleRow(
        id: id ?? this.id,
        make: make ?? this.make,
        model: model ?? this.model,
        year: year ?? this.year,
        fuelType: fuelType ?? this.fuelType,
        hasGnc: hasGnc ?? this.hasGnc,
        currentKm: currentKm ?? this.currentKm,
        lastKmUpdateAt: lastKmUpdateAt ?? this.lastKmUpdateAt,
        createdAt: createdAt ?? this.createdAt,
      );
  VehicleRow copyWithCompanion(VehiclesCompanion data) {
    return VehicleRow(
      id: data.id.present ? data.id.value : this.id,
      make: data.make.present ? data.make.value : this.make,
      model: data.model.present ? data.model.value : this.model,
      year: data.year.present ? data.year.value : this.year,
      fuelType: data.fuelType.present ? data.fuelType.value : this.fuelType,
      hasGnc: data.hasGnc.present ? data.hasGnc.value : this.hasGnc,
      currentKm: data.currentKm.present ? data.currentKm.value : this.currentKm,
      lastKmUpdateAt: data.lastKmUpdateAt.present
          ? data.lastKmUpdateAt.value
          : this.lastKmUpdateAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleRow(')
          ..write('id: $id, ')
          ..write('make: $make, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('fuelType: $fuelType, ')
          ..write('hasGnc: $hasGnc, ')
          ..write('currentKm: $currentKm, ')
          ..write('lastKmUpdateAt: $lastKmUpdateAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, make, model, year, fuelType, hasGnc,
      currentKm, lastKmUpdateAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleRow &&
          other.id == this.id &&
          other.make == this.make &&
          other.model == this.model &&
          other.year == this.year &&
          other.fuelType == this.fuelType &&
          other.hasGnc == this.hasGnc &&
          other.currentKm == this.currentKm &&
          other.lastKmUpdateAt == this.lastKmUpdateAt &&
          other.createdAt == this.createdAt);
}

class VehiclesCompanion extends UpdateCompanion<VehicleRow> {
  final Value<int> id;
  final Value<String> make;
  final Value<String> model;
  final Value<int> year;
  final Value<String> fuelType;
  final Value<int> hasGnc;
  final Value<int> currentKm;
  final Value<int> lastKmUpdateAt;
  final Value<int> createdAt;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.make = const Value.absent(),
    this.model = const Value.absent(),
    this.year = const Value.absent(),
    this.fuelType = const Value.absent(),
    this.hasGnc = const Value.absent(),
    this.currentKm = const Value.absent(),
    this.lastKmUpdateAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VehiclesCompanion.insert({
    this.id = const Value.absent(),
    required String make,
    required String model,
    required int year,
    required String fuelType,
    this.hasGnc = const Value.absent(),
    required int currentKm,
    required int lastKmUpdateAt,
    required int createdAt,
  })  : make = Value(make),
        model = Value(model),
        year = Value(year),
        fuelType = Value(fuelType),
        currentKm = Value(currentKm),
        lastKmUpdateAt = Value(lastKmUpdateAt),
        createdAt = Value(createdAt);
  static Insertable<VehicleRow> custom({
    Expression<int>? id,
    Expression<String>? make,
    Expression<String>? model,
    Expression<int>? year,
    Expression<String>? fuelType,
    Expression<int>? hasGnc,
    Expression<int>? currentKm,
    Expression<int>? lastKmUpdateAt,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (make != null) 'make': make,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (fuelType != null) 'fuel_type': fuelType,
      if (hasGnc != null) 'has_gnc': hasGnc,
      if (currentKm != null) 'current_km': currentKm,
      if (lastKmUpdateAt != null) 'last_km_update_at': lastKmUpdateAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VehiclesCompanion copyWith(
      {Value<int>? id,
      Value<String>? make,
      Value<String>? model,
      Value<int>? year,
      Value<String>? fuelType,
      Value<int>? hasGnc,
      Value<int>? currentKm,
      Value<int>? lastKmUpdateAt,
      Value<int>? createdAt}) {
    return VehiclesCompanion(
      id: id ?? this.id,
      make: make ?? this.make,
      model: model ?? this.model,
      year: year ?? this.year,
      fuelType: fuelType ?? this.fuelType,
      hasGnc: hasGnc ?? this.hasGnc,
      currentKm: currentKm ?? this.currentKm,
      lastKmUpdateAt: lastKmUpdateAt ?? this.lastKmUpdateAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (make.present) {
      map['make'] = Variable<String>(make.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (fuelType.present) {
      map['fuel_type'] = Variable<String>(fuelType.value);
    }
    if (hasGnc.present) {
      map['has_gnc'] = Variable<int>(hasGnc.value);
    }
    if (currentKm.present) {
      map['current_km'] = Variable<int>(currentKm.value);
    }
    if (lastKmUpdateAt.present) {
      map['last_km_update_at'] = Variable<int>(lastKmUpdateAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('make: $make, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('fuelType: $fuelType, ')
          ..write('hasGnc: $hasGnc, ')
          ..write('currentKm: $currentKm, ')
          ..write('lastKmUpdateAt: $lastKmUpdateAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final Settings settings = Settings(this);
  late final Reminders reminders = Reminders(this);
  late final IntervalOverrides intervalOverrides = IntervalOverrides(this);
  late final ServiceRecords serviceRecords = ServiceRecords(this);
  late final MaintenanceTypes maintenanceTypes = MaintenanceTypes(this);
  late final Vehicles vehicles = Vehicles(this);
  late final VehicleDao vehicleDao = VehicleDao(this as AppDatabase);
  late final MaintenanceTypeDao maintenanceTypeDao =
      MaintenanceTypeDao(this as AppDatabase);
  late final ServiceRecordDao serviceRecordDao =
      ServiceRecordDao(this as AppDatabase);
  late final IntervalOverrideDao intervalOverrideDao =
      IntervalOverrideDao(this as AppDatabase);
  late final ReminderDao reminderDao = ReminderDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        settings,
        reminders,
        intervalOverrides,
        serviceRecords,
        maintenanceTypes,
        vehicles
      ];
}

typedef $SettingsCreateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<String> defaultCurrency,
  Value<String> dateFormat,
  Value<int> kmWarningThreshold,
  Value<int> notificationsEnabled,
  Value<int> daysBeforeDue,
});
typedef $SettingsUpdateCompanionBuilder = SettingsCompanion Function({
  Value<int> id,
  Value<String> defaultCurrency,
  Value<String> dateFormat,
  Value<int> kmWarningThreshold,
  Value<int> notificationsEnabled,
  Value<int> daysBeforeDue,
});

class $SettingsFilterComposer extends Composer<_$AppDatabase, Settings> {
  $SettingsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get defaultCurrency => $composableBuilder(
      column: $table.defaultCurrency,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateFormat => $composableBuilder(
      column: $table.dateFormat, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get kmWarningThreshold => $composableBuilder(
      column: $table.kmWarningThreshold,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get notificationsEnabled => $composableBuilder(
      column: $table.notificationsEnabled,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get daysBeforeDue => $composableBuilder(
      column: $table.daysBeforeDue, builder: (column) => ColumnFilters(column));
}

class $SettingsOrderingComposer extends Composer<_$AppDatabase, Settings> {
  $SettingsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get defaultCurrency => $composableBuilder(
      column: $table.defaultCurrency,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateFormat => $composableBuilder(
      column: $table.dateFormat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get kmWarningThreshold => $composableBuilder(
      column: $table.kmWarningThreshold,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get notificationsEnabled => $composableBuilder(
      column: $table.notificationsEnabled,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get daysBeforeDue => $composableBuilder(
      column: $table.daysBeforeDue,
      builder: (column) => ColumnOrderings(column));
}

class $SettingsAnnotationComposer extends Composer<_$AppDatabase, Settings> {
  $SettingsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get defaultCurrency => $composableBuilder(
      column: $table.defaultCurrency, builder: (column) => column);

  GeneratedColumn<String> get dateFormat => $composableBuilder(
      column: $table.dateFormat, builder: (column) => column);

  GeneratedColumn<int> get kmWarningThreshold => $composableBuilder(
      column: $table.kmWarningThreshold, builder: (column) => column);

  GeneratedColumn<int> get notificationsEnabled => $composableBuilder(
      column: $table.notificationsEnabled, builder: (column) => column);

  GeneratedColumn<int> get daysBeforeDue => $composableBuilder(
      column: $table.daysBeforeDue, builder: (column) => column);
}

class $SettingsTableManager extends RootTableManager<
    _$AppDatabase,
    Settings,
    SettingRow,
    $SettingsFilterComposer,
    $SettingsOrderingComposer,
    $SettingsAnnotationComposer,
    $SettingsCreateCompanionBuilder,
    $SettingsUpdateCompanionBuilder,
    (SettingRow, BaseReferences<_$AppDatabase, Settings, SettingRow>),
    SettingRow,
    PrefetchHooks Function()> {
  $SettingsTableManager(_$AppDatabase db, Settings table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $SettingsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $SettingsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $SettingsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> defaultCurrency = const Value.absent(),
            Value<String> dateFormat = const Value.absent(),
            Value<int> kmWarningThreshold = const Value.absent(),
            Value<int> notificationsEnabled = const Value.absent(),
            Value<int> daysBeforeDue = const Value.absent(),
          }) =>
              SettingsCompanion(
            id: id,
            defaultCurrency: defaultCurrency,
            dateFormat: dateFormat,
            kmWarningThreshold: kmWarningThreshold,
            notificationsEnabled: notificationsEnabled,
            daysBeforeDue: daysBeforeDue,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> defaultCurrency = const Value.absent(),
            Value<String> dateFormat = const Value.absent(),
            Value<int> kmWarningThreshold = const Value.absent(),
            Value<int> notificationsEnabled = const Value.absent(),
            Value<int> daysBeforeDue = const Value.absent(),
          }) =>
              SettingsCompanion.insert(
            id: id,
            defaultCurrency: defaultCurrency,
            dateFormat: dateFormat,
            kmWarningThreshold: kmWarningThreshold,
            notificationsEnabled: notificationsEnabled,
            daysBeforeDue: daysBeforeDue,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $SettingsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Settings,
    SettingRow,
    $SettingsFilterComposer,
    $SettingsOrderingComposer,
    $SettingsAnnotationComposer,
    $SettingsCreateCompanionBuilder,
    $SettingsUpdateCompanionBuilder,
    (SettingRow, BaseReferences<_$AppDatabase, Settings, SettingRow>),
    SettingRow,
    PrefetchHooks Function()>;
typedef $RemindersCreateCompanionBuilder = RemindersCompanion Function({
  Value<int> id,
  required int vehicleId,
  required int maintenanceTypeId,
  Value<int?> remindAtKm,
  Value<int?> remindAtDate,
  Value<int> isDismissed,
  Value<int?> notificationId,
});
typedef $RemindersUpdateCompanionBuilder = RemindersCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<int> maintenanceTypeId,
  Value<int?> remindAtKm,
  Value<int?> remindAtDate,
  Value<int> isDismissed,
  Value<int?> notificationId,
});

class $RemindersFilterComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get vehicleId => $composableBuilder(
      column: $table.vehicleId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get remindAtKm => $composableBuilder(
      column: $table.remindAtKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get remindAtDate => $composableBuilder(
      column: $table.remindAtDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get isDismissed => $composableBuilder(
      column: $table.isDismissed, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get notificationId => $composableBuilder(
      column: $table.notificationId,
      builder: (column) => ColumnFilters(column));
}

class $RemindersOrderingComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get vehicleId => $composableBuilder(
      column: $table.vehicleId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get remindAtKm => $composableBuilder(
      column: $table.remindAtKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get remindAtDate => $composableBuilder(
      column: $table.remindAtDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get isDismissed => $composableBuilder(
      column: $table.isDismissed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get notificationId => $composableBuilder(
      column: $table.notificationId,
      builder: (column) => ColumnOrderings(column));
}

class $RemindersAnnotationComposer extends Composer<_$AppDatabase, Reminders> {
  $RemindersAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId, builder: (column) => column);

  GeneratedColumn<int> get remindAtKm => $composableBuilder(
      column: $table.remindAtKm, builder: (column) => column);

  GeneratedColumn<int> get remindAtDate => $composableBuilder(
      column: $table.remindAtDate, builder: (column) => column);

  GeneratedColumn<int> get isDismissed => $composableBuilder(
      column: $table.isDismissed, builder: (column) => column);

  GeneratedColumn<int> get notificationId => $composableBuilder(
      column: $table.notificationId, builder: (column) => column);
}

class $RemindersTableManager extends RootTableManager<
    _$AppDatabase,
    Reminders,
    ReminderRow,
    $RemindersFilterComposer,
    $RemindersOrderingComposer,
    $RemindersAnnotationComposer,
    $RemindersCreateCompanionBuilder,
    $RemindersUpdateCompanionBuilder,
    (ReminderRow, BaseReferences<_$AppDatabase, Reminders, ReminderRow>),
    ReminderRow,
    PrefetchHooks Function()> {
  $RemindersTableManager(_$AppDatabase db, Reminders table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RemindersFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RemindersOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RemindersAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> vehicleId = const Value.absent(),
            Value<int> maintenanceTypeId = const Value.absent(),
            Value<int?> remindAtKm = const Value.absent(),
            Value<int?> remindAtDate = const Value.absent(),
            Value<int> isDismissed = const Value.absent(),
            Value<int?> notificationId = const Value.absent(),
          }) =>
              RemindersCompanion(
            id: id,
            vehicleId: vehicleId,
            maintenanceTypeId: maintenanceTypeId,
            remindAtKm: remindAtKm,
            remindAtDate: remindAtDate,
            isDismissed: isDismissed,
            notificationId: notificationId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int vehicleId,
            required int maintenanceTypeId,
            Value<int?> remindAtKm = const Value.absent(),
            Value<int?> remindAtDate = const Value.absent(),
            Value<int> isDismissed = const Value.absent(),
            Value<int?> notificationId = const Value.absent(),
          }) =>
              RemindersCompanion.insert(
            id: id,
            vehicleId: vehicleId,
            maintenanceTypeId: maintenanceTypeId,
            remindAtKm: remindAtKm,
            remindAtDate: remindAtDate,
            isDismissed: isDismissed,
            notificationId: notificationId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $RemindersProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Reminders,
    ReminderRow,
    $RemindersFilterComposer,
    $RemindersOrderingComposer,
    $RemindersAnnotationComposer,
    $RemindersCreateCompanionBuilder,
    $RemindersUpdateCompanionBuilder,
    (ReminderRow, BaseReferences<_$AppDatabase, Reminders, ReminderRow>),
    ReminderRow,
    PrefetchHooks Function()>;
typedef $IntervalOverridesCreateCompanionBuilder = IntervalOverridesCompanion
    Function({
  Value<int> id,
  required int vehicleId,
  required int maintenanceTypeId,
  required int intervalKm,
  required int intervalMonths,
});
typedef $IntervalOverridesUpdateCompanionBuilder = IntervalOverridesCompanion
    Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<int> maintenanceTypeId,
  Value<int> intervalKm,
  Value<int> intervalMonths,
});

class $IntervalOverridesFilterComposer
    extends Composer<_$AppDatabase, IntervalOverrides> {
  $IntervalOverridesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get vehicleId => $composableBuilder(
      column: $table.vehicleId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get intervalKm => $composableBuilder(
      column: $table.intervalKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get intervalMonths => $composableBuilder(
      column: $table.intervalMonths,
      builder: (column) => ColumnFilters(column));
}

class $IntervalOverridesOrderingComposer
    extends Composer<_$AppDatabase, IntervalOverrides> {
  $IntervalOverridesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get vehicleId => $composableBuilder(
      column: $table.vehicleId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get intervalKm => $composableBuilder(
      column: $table.intervalKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get intervalMonths => $composableBuilder(
      column: $table.intervalMonths,
      builder: (column) => ColumnOrderings(column));
}

class $IntervalOverridesAnnotationComposer
    extends Composer<_$AppDatabase, IntervalOverrides> {
  $IntervalOverridesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId, builder: (column) => column);

  GeneratedColumn<int> get intervalKm => $composableBuilder(
      column: $table.intervalKm, builder: (column) => column);

  GeneratedColumn<int> get intervalMonths => $composableBuilder(
      column: $table.intervalMonths, builder: (column) => column);
}

class $IntervalOverridesTableManager extends RootTableManager<
    _$AppDatabase,
    IntervalOverrides,
    IntervalOverrideRow,
    $IntervalOverridesFilterComposer,
    $IntervalOverridesOrderingComposer,
    $IntervalOverridesAnnotationComposer,
    $IntervalOverridesCreateCompanionBuilder,
    $IntervalOverridesUpdateCompanionBuilder,
    (
      IntervalOverrideRow,
      BaseReferences<_$AppDatabase, IntervalOverrides, IntervalOverrideRow>
    ),
    IntervalOverrideRow,
    PrefetchHooks Function()> {
  $IntervalOverridesTableManager(_$AppDatabase db, IntervalOverrides table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $IntervalOverridesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $IntervalOverridesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $IntervalOverridesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> vehicleId = const Value.absent(),
            Value<int> maintenanceTypeId = const Value.absent(),
            Value<int> intervalKm = const Value.absent(),
            Value<int> intervalMonths = const Value.absent(),
          }) =>
              IntervalOverridesCompanion(
            id: id,
            vehicleId: vehicleId,
            maintenanceTypeId: maintenanceTypeId,
            intervalKm: intervalKm,
            intervalMonths: intervalMonths,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int vehicleId,
            required int maintenanceTypeId,
            required int intervalKm,
            required int intervalMonths,
          }) =>
              IntervalOverridesCompanion.insert(
            id: id,
            vehicleId: vehicleId,
            maintenanceTypeId: maintenanceTypeId,
            intervalKm: intervalKm,
            intervalMonths: intervalMonths,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $IntervalOverridesProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    IntervalOverrides,
    IntervalOverrideRow,
    $IntervalOverridesFilterComposer,
    $IntervalOverridesOrderingComposer,
    $IntervalOverridesAnnotationComposer,
    $IntervalOverridesCreateCompanionBuilder,
    $IntervalOverridesUpdateCompanionBuilder,
    (
      IntervalOverrideRow,
      BaseReferences<_$AppDatabase, IntervalOverrides, IntervalOverrideRow>
    ),
    IntervalOverrideRow,
    PrefetchHooks Function()>;
typedef $ServiceRecordsCreateCompanionBuilder = ServiceRecordsCompanion
    Function({
  Value<int> id,
  required int vehicleId,
  required int maintenanceTypeId,
  required int serviceDate,
  required int kmAtService,
  Value<double?> cost,
  Value<String?> notes,
});
typedef $ServiceRecordsUpdateCompanionBuilder = ServiceRecordsCompanion
    Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<int> maintenanceTypeId,
  Value<int> serviceDate,
  Value<int> kmAtService,
  Value<double?> cost,
  Value<String?> notes,
});

class $ServiceRecordsFilterComposer
    extends Composer<_$AppDatabase, ServiceRecords> {
  $ServiceRecordsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get vehicleId => $composableBuilder(
      column: $table.vehicleId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get serviceDate => $composableBuilder(
      column: $table.serviceDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get kmAtService => $composableBuilder(
      column: $table.kmAtService, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get cost => $composableBuilder(
      column: $table.cost, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));
}

class $ServiceRecordsOrderingComposer
    extends Composer<_$AppDatabase, ServiceRecords> {
  $ServiceRecordsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get vehicleId => $composableBuilder(
      column: $table.vehicleId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get serviceDate => $composableBuilder(
      column: $table.serviceDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get kmAtService => $composableBuilder(
      column: $table.kmAtService, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get cost => $composableBuilder(
      column: $table.cost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $ServiceRecordsAnnotationComposer
    extends Composer<_$AppDatabase, ServiceRecords> {
  $ServiceRecordsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get maintenanceTypeId => $composableBuilder(
      column: $table.maintenanceTypeId, builder: (column) => column);

  GeneratedColumn<int> get serviceDate => $composableBuilder(
      column: $table.serviceDate, builder: (column) => column);

  GeneratedColumn<int> get kmAtService => $composableBuilder(
      column: $table.kmAtService, builder: (column) => column);

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $ServiceRecordsTableManager extends RootTableManager<
    _$AppDatabase,
    ServiceRecords,
    ServiceRecordRow,
    $ServiceRecordsFilterComposer,
    $ServiceRecordsOrderingComposer,
    $ServiceRecordsAnnotationComposer,
    $ServiceRecordsCreateCompanionBuilder,
    $ServiceRecordsUpdateCompanionBuilder,
    (
      ServiceRecordRow,
      BaseReferences<_$AppDatabase, ServiceRecords, ServiceRecordRow>
    ),
    ServiceRecordRow,
    PrefetchHooks Function()> {
  $ServiceRecordsTableManager(_$AppDatabase db, ServiceRecords table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ServiceRecordsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ServiceRecordsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ServiceRecordsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> vehicleId = const Value.absent(),
            Value<int> maintenanceTypeId = const Value.absent(),
            Value<int> serviceDate = const Value.absent(),
            Value<int> kmAtService = const Value.absent(),
            Value<double?> cost = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              ServiceRecordsCompanion(
            id: id,
            vehicleId: vehicleId,
            maintenanceTypeId: maintenanceTypeId,
            serviceDate: serviceDate,
            kmAtService: kmAtService,
            cost: cost,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int vehicleId,
            required int maintenanceTypeId,
            required int serviceDate,
            required int kmAtService,
            Value<double?> cost = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              ServiceRecordsCompanion.insert(
            id: id,
            vehicleId: vehicleId,
            maintenanceTypeId: maintenanceTypeId,
            serviceDate: serviceDate,
            kmAtService: kmAtService,
            cost: cost,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $ServiceRecordsProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    ServiceRecords,
    ServiceRecordRow,
    $ServiceRecordsFilterComposer,
    $ServiceRecordsOrderingComposer,
    $ServiceRecordsAnnotationComposer,
    $ServiceRecordsCreateCompanionBuilder,
    $ServiceRecordsUpdateCompanionBuilder,
    (
      ServiceRecordRow,
      BaseReferences<_$AppDatabase, ServiceRecords, ServiceRecordRow>
    ),
    ServiceRecordRow,
    PrefetchHooks Function()>;
typedef $MaintenanceTypesCreateCompanionBuilder = MaintenanceTypesCompanion
    Function({
  Value<int> id,
  required String code,
  required String nameEs,
  required int defaultIntervalKm,
  required int defaultIntervalMonths,
});
typedef $MaintenanceTypesUpdateCompanionBuilder = MaintenanceTypesCompanion
    Function({
  Value<int> id,
  Value<String> code,
  Value<String> nameEs,
  Value<int> defaultIntervalKm,
  Value<int> defaultIntervalMonths,
});

class $MaintenanceTypesFilterComposer
    extends Composer<_$AppDatabase, MaintenanceTypes> {
  $MaintenanceTypesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nameEs => $composableBuilder(
      column: $table.nameEs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defaultIntervalKm => $composableBuilder(
      column: $table.defaultIntervalKm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defaultIntervalMonths => $composableBuilder(
      column: $table.defaultIntervalMonths,
      builder: (column) => ColumnFilters(column));
}

class $MaintenanceTypesOrderingComposer
    extends Composer<_$AppDatabase, MaintenanceTypes> {
  $MaintenanceTypesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get code => $composableBuilder(
      column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nameEs => $composableBuilder(
      column: $table.nameEs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defaultIntervalKm => $composableBuilder(
      column: $table.defaultIntervalKm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defaultIntervalMonths => $composableBuilder(
      column: $table.defaultIntervalMonths,
      builder: (column) => ColumnOrderings(column));
}

class $MaintenanceTypesAnnotationComposer
    extends Composer<_$AppDatabase, MaintenanceTypes> {
  $MaintenanceTypesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get nameEs =>
      $composableBuilder(column: $table.nameEs, builder: (column) => column);

  GeneratedColumn<int> get defaultIntervalKm => $composableBuilder(
      column: $table.defaultIntervalKm, builder: (column) => column);

  GeneratedColumn<int> get defaultIntervalMonths => $composableBuilder(
      column: $table.defaultIntervalMonths, builder: (column) => column);
}

class $MaintenanceTypesTableManager extends RootTableManager<
    _$AppDatabase,
    MaintenanceTypes,
    MaintenanceTypeRow,
    $MaintenanceTypesFilterComposer,
    $MaintenanceTypesOrderingComposer,
    $MaintenanceTypesAnnotationComposer,
    $MaintenanceTypesCreateCompanionBuilder,
    $MaintenanceTypesUpdateCompanionBuilder,
    (
      MaintenanceTypeRow,
      BaseReferences<_$AppDatabase, MaintenanceTypes, MaintenanceTypeRow>
    ),
    MaintenanceTypeRow,
    PrefetchHooks Function()> {
  $MaintenanceTypesTableManager(_$AppDatabase db, MaintenanceTypes table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MaintenanceTypesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MaintenanceTypesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MaintenanceTypesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> code = const Value.absent(),
            Value<String> nameEs = const Value.absent(),
            Value<int> defaultIntervalKm = const Value.absent(),
            Value<int> defaultIntervalMonths = const Value.absent(),
          }) =>
              MaintenanceTypesCompanion(
            id: id,
            code: code,
            nameEs: nameEs,
            defaultIntervalKm: defaultIntervalKm,
            defaultIntervalMonths: defaultIntervalMonths,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String code,
            required String nameEs,
            required int defaultIntervalKm,
            required int defaultIntervalMonths,
          }) =>
              MaintenanceTypesCompanion.insert(
            id: id,
            code: code,
            nameEs: nameEs,
            defaultIntervalKm: defaultIntervalKm,
            defaultIntervalMonths: defaultIntervalMonths,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $MaintenanceTypesProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    MaintenanceTypes,
    MaintenanceTypeRow,
    $MaintenanceTypesFilterComposer,
    $MaintenanceTypesOrderingComposer,
    $MaintenanceTypesAnnotationComposer,
    $MaintenanceTypesCreateCompanionBuilder,
    $MaintenanceTypesUpdateCompanionBuilder,
    (
      MaintenanceTypeRow,
      BaseReferences<_$AppDatabase, MaintenanceTypes, MaintenanceTypeRow>
    ),
    MaintenanceTypeRow,
    PrefetchHooks Function()>;
typedef $VehiclesCreateCompanionBuilder = VehiclesCompanion Function({
  Value<int> id,
  required String make,
  required String model,
  required int year,
  required String fuelType,
  Value<int> hasGnc,
  required int currentKm,
  required int lastKmUpdateAt,
  required int createdAt,
});
typedef $VehiclesUpdateCompanionBuilder = VehiclesCompanion Function({
  Value<int> id,
  Value<String> make,
  Value<String> model,
  Value<int> year,
  Value<String> fuelType,
  Value<int> hasGnc,
  Value<int> currentKm,
  Value<int> lastKmUpdateAt,
  Value<int> createdAt,
});

class $VehiclesFilterComposer extends Composer<_$AppDatabase, Vehicles> {
  $VehiclesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get make => $composableBuilder(
      column: $table.make, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get model => $composableBuilder(
      column: $table.model, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get year => $composableBuilder(
      column: $table.year, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fuelType => $composableBuilder(
      column: $table.fuelType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hasGnc => $composableBuilder(
      column: $table.hasGnc, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentKm => $composableBuilder(
      column: $table.currentKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastKmUpdateAt => $composableBuilder(
      column: $table.lastKmUpdateAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $VehiclesOrderingComposer extends Composer<_$AppDatabase, Vehicles> {
  $VehiclesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get make => $composableBuilder(
      column: $table.make, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get model => $composableBuilder(
      column: $table.model, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get year => $composableBuilder(
      column: $table.year, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fuelType => $composableBuilder(
      column: $table.fuelType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hasGnc => $composableBuilder(
      column: $table.hasGnc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentKm => $composableBuilder(
      column: $table.currentKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastKmUpdateAt => $composableBuilder(
      column: $table.lastKmUpdateAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $VehiclesAnnotationComposer extends Composer<_$AppDatabase, Vehicles> {
  $VehiclesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get make =>
      $composableBuilder(column: $table.make, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get fuelType =>
      $composableBuilder(column: $table.fuelType, builder: (column) => column);

  GeneratedColumn<int> get hasGnc =>
      $composableBuilder(column: $table.hasGnc, builder: (column) => column);

  GeneratedColumn<int> get currentKm =>
      $composableBuilder(column: $table.currentKm, builder: (column) => column);

  GeneratedColumn<int> get lastKmUpdateAt => $composableBuilder(
      column: $table.lastKmUpdateAt, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $VehiclesTableManager extends RootTableManager<
    _$AppDatabase,
    Vehicles,
    VehicleRow,
    $VehiclesFilterComposer,
    $VehiclesOrderingComposer,
    $VehiclesAnnotationComposer,
    $VehiclesCreateCompanionBuilder,
    $VehiclesUpdateCompanionBuilder,
    (VehicleRow, BaseReferences<_$AppDatabase, Vehicles, VehicleRow>),
    VehicleRow,
    PrefetchHooks Function()> {
  $VehiclesTableManager(_$AppDatabase db, Vehicles table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $VehiclesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $VehiclesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $VehiclesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> make = const Value.absent(),
            Value<String> model = const Value.absent(),
            Value<int> year = const Value.absent(),
            Value<String> fuelType = const Value.absent(),
            Value<int> hasGnc = const Value.absent(),
            Value<int> currentKm = const Value.absent(),
            Value<int> lastKmUpdateAt = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
          }) =>
              VehiclesCompanion(
            id: id,
            make: make,
            model: model,
            year: year,
            fuelType: fuelType,
            hasGnc: hasGnc,
            currentKm: currentKm,
            lastKmUpdateAt: lastKmUpdateAt,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String make,
            required String model,
            required int year,
            required String fuelType,
            Value<int> hasGnc = const Value.absent(),
            required int currentKm,
            required int lastKmUpdateAt,
            required int createdAt,
          }) =>
              VehiclesCompanion.insert(
            id: id,
            make: make,
            model: model,
            year: year,
            fuelType: fuelType,
            hasGnc: hasGnc,
            currentKm: currentKm,
            lastKmUpdateAt: lastKmUpdateAt,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $VehiclesProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    Vehicles,
    VehicleRow,
    $VehiclesFilterComposer,
    $VehiclesOrderingComposer,
    $VehiclesAnnotationComposer,
    $VehiclesCreateCompanionBuilder,
    $VehiclesUpdateCompanionBuilder,
    (VehicleRow, BaseReferences<_$AppDatabase, Vehicles, VehicleRow>),
    VehicleRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $SettingsTableManager get settings =>
      $SettingsTableManager(_db, _db.settings);
  $RemindersTableManager get reminders =>
      $RemindersTableManager(_db, _db.reminders);
  $IntervalOverridesTableManager get intervalOverrides =>
      $IntervalOverridesTableManager(_db, _db.intervalOverrides);
  $ServiceRecordsTableManager get serviceRecords =>
      $ServiceRecordsTableManager(_db, _db.serviceRecords);
  $MaintenanceTypesTableManager get maintenanceTypes =>
      $MaintenanceTypesTableManager(_db, _db.maintenanceTypes);
  $VehiclesTableManager get vehicles =>
      $VehiclesTableManager(_db, _db.vehicles);
}
