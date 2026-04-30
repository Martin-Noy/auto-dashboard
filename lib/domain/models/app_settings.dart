import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

@freezed
class AppSettings with _$AppSettings {
  const factory AppSettings({
    required int id,
    required String defaultCurrency,
    required String dateFormat,
    required int kmWarningThreshold,
    // TODO: product to confirm default (spec says 7)
    @Default(true) bool notificationsEnabled,
    @Default(7) int daysBeforeDue,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}
