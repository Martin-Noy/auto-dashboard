// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppSettingsImpl _$$AppSettingsImplFromJson(Map<String, dynamic> json) =>
    _$AppSettingsImpl(
      id: (json['id'] as num).toInt(),
      defaultCurrency: json['default_currency'] as String,
      dateFormat: json['date_format'] as String,
      kmWarningThreshold: (json['km_warning_threshold'] as num).toInt(),
      notificationsEnabled: json['notifications_enabled'] as bool? ?? true,
      daysBeforeDue: (json['days_before_due'] as num?)?.toInt() ?? 7,
    );

Map<String, dynamic> _$$AppSettingsImplToJson(_$AppSettingsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'default_currency': instance.defaultCurrency,
      'date_format': instance.dateFormat,
      'km_warning_threshold': instance.kmWarningThreshold,
      'notifications_enabled': instance.notificationsEnabled,
      'days_before_due': instance.daysBeforeDue,
    };
