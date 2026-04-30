import '../models/service_record.dart';

/// Calculadora pura de mantenimiento.
/// Sin dependencias de Flutter — totalmente testeable con Dart puro.
class MaintenanceCalculator {
  /// Calcula la fecha del próximo service.
  ///
  /// Retorna null si no existe un service previo (nunca se realizó).
  DateTime? nextServiceDate({
    required ServiceRecord lastService,
    required int intervalKm,
    required int intervalMonths,
    required int currentKm,
    bool hasGnc = false,
    double gncMultiplier = 0.7,
  }) {
    final effectiveIntervalKm =
        hasGnc ? (intervalKm * gncMultiplier).floor() : intervalKm;

    final byKm = currentKm >= lastService.kmAtService + effectiveIntervalKm;

    final byDate = lastService.serviceDate
        .add(Duration(days: intervalMonths * 30))
        .isBefore(DateTime.now().toUtc());

    if (byKm || byDate) {
      // Ya está vencido
      return lastService.serviceDate
          .add(Duration(days: intervalMonths * 30));
    }

    // Próximo service es el que vence antes
    final nextByDate =
        lastService.serviceDate.add(Duration(days: intervalMonths * 30));

    final kmLeft =
        (lastService.kmAtService + effectiveIntervalKm) - currentKm;
    // Estimación aproximada: 1500 km/mes promedio
    const kmPerMonth = 1500;
    final monthsLeft = kmLeft / kmPerMonth;
    final nextByKm = DateTime.now()
        .toUtc()
        .add(Duration(days: (monthsLeft * 30).round()));

    return nextByDate.isBefore(nextByKm) ? nextByDate : nextByKm;
  }

  /// Determina si el service está vencido (por km o por fecha).
  bool isOverdue({
    required ServiceRecord lastService,
    required int intervalKm,
    required int intervalMonths,
    required int currentKm,
    bool hasGnc = false,
    double gncMultiplier = 0.7,
  }) {
    final effectiveIntervalKm =
        hasGnc ? (intervalKm * gncMultiplier).floor() : intervalKm;

    final overdueByKm =
        currentKm >= lastService.kmAtService + effectiveIntervalKm;

    final overdueByDate = lastService.serviceDate
        .add(Duration(days: intervalMonths * 30))
        .isBefore(DateTime.now().toUtc());

    return overdueByKm || overdueByDate;
  }
}
