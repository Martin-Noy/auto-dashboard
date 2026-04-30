import 'package:flutter_test/flutter_test.dart';
import 'package:auto_dashboard/domain/services/notification_service.dart';

void main() {
  group('NotificationService.notificationId', () {
    test('same vehicleId + typeCode always produces same id', () {
      final id1 = NotificationService.notificationId(1, 'oil_change');
      final id2 = NotificationService.notificationId(1, 'oil_change');

      expect(id1, equals(id2));
    });

    test('id is always non-negative', () {
      final id = NotificationService.notificationId(99, 'timing_belt');

      expect(id, greaterThanOrEqualTo(0));
    });

    test('different typeCode produces different id for same vehicleId', () {
      final id1 = NotificationService.notificationId(1, 'oil_change');
      final id2 = NotificationService.notificationId(1, 'air_filter');

      expect(id1, isNot(equals(id2)));
    });

    test('different vehicleId produces different id for same typeCode', () {
      final id1 = NotificationService.notificationId(1, 'oil_change');
      final id2 = NotificationService.notificationId(2, 'oil_change');

      expect(id1, isNot(equals(id2)));
    });

    test('id fits in 32-bit positive int range', () {
      final id = NotificationService.notificationId(9999, 'timing_belt');

      // Android notification IDs must fit in 32-bit signed int
      expect(id, lessThanOrEqualTo(0x7FFFFFFF));
    });
  });
}
