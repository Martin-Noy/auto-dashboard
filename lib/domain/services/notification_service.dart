import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

/// Servicio singleton de notificaciones locales.
///
/// Inicializar con [NotificationService.init] antes de usar.
/// Expone [schedule], [cancel] y [cancelAll].
class NotificationService {
  NotificationService._();

  static NotificationService? _instance;

  final _plugin = FlutterLocalNotificationsPlugin();

  static const _channelId = 'maintenance_reminders';
  static const _channelName = 'Recordatorios de mantenimiento';

  // ignore: unused_field — kept for future use
  late void Function(String? payload) _onNotificationTap;

  /// Inicializa el servicio. Debe llamarse una sola vez en [main.dart].
  ///
  /// Si ya fue inicializado, retorna la instancia existente (double-init guard).
  static Future<NotificationService> init({
    required void Function(String? payload) onNotificationTap,
  }) async {
    if (_instance != null) return _instance!;

    final service = NotificationService._();
    service._onNotificationTap = onNotificationTap;

    tz.initializeTimeZones();
    final localTimezone = await FlutterTimezone.getLocalTimezone();
    try {
      tz.setLocalLocation(tz.getLocation('America/Argentina/Buenos_Aires'));
    } catch (_) {
      // Fallback to device timezone if AR timezone not found
      tz.setLocalLocation(tz.getLocation(localTimezone));
    }

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);

    await service._plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        onNotificationTap(details.payload);
      },
    );

    _instance = service;
    return service;
  }

  /// Genera un ID de notificación determinístico y siempre positivo.
  ///
  /// El mismo par (vehicleId, typeCode) siempre produce el mismo int.
  static int notificationId(int vehicleId, String typeCode) =>
      '$vehicleId:$typeCode'.hashCode & 0x7FFFFFFF;

  /// Agenda una notificación local para [scheduledDate].
  ///
  /// Si [scheduledDate] ya pasó, no se agenda (no error).
  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    if (scheduledDate.isBefore(DateTime.now())) return;

    final tzDate = tz.TZDateTime.from(scheduledDate, tz.local);

    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      importance: Importance.high,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tzDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );
  }

  /// Cancela la notificación con el [id] dado.
  Future<void> cancel(int id) async {
    await _plugin.cancel(id);
  }

  /// Cancela todas las notificaciones pendientes.
  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  /// Solo para tests — permite resetear la instancia singleton.
  // ignore: invalid_use_of_visible_for_testing_member
  static void resetForTest() {
    _instance = null;
  }
}
