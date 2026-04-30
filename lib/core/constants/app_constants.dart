/// Constantes globales de la aplicación.
class AppConstants {
  AppConstants._();

  /// Versión actual del schema de la base de datos.
  static const int schemaVersion = 2;

  /// Ruta del asset con los intervalos de mantenimiento.
  static const String maintenanceIntervalsAsset =
      'assets/maintenance_intervals.json';

  /// Nota: todas las fechas se almacenan en UTC internamente.
  /// La conversión a America/Argentina/Buenos_Aires (UTC-3) ocurre
  /// únicamente en la capa de presentación.
  static const String localTimezone = 'America/Argentina/Buenos_Aires';
}
