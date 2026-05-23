import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/goals/domain/services/early_sub_goal_unlock_service.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  setUpAll(initTestEnvironment);

  group('EarlySubGoalUnlockService.calculateEarlyUnlockCost', () {
    late EarlySubGoalUnlockService service;
    late MockTimePeriodRepository mockTimePeriodRepository;

    setUp(() {
      mockTimePeriodRepository = MockTimePeriodRepository();
      service = EarlySubGoalUnlockService(mockTimePeriodRepository);
    });

    test('returns 0 when on time (now >= plannedStart)', () {
      final cost = service.calculateEarlyUnlockCost(
        plannedStart: DateTime(2025, 3, 10),
        now: DateTime(2025, 3, 10),
      );
      expect(cost, 0);
    });

    test('returns 0 when late (now > plannedStart)', () {
      final cost = service.calculateEarlyUnlockCost(
        plannedStart: DateTime(2025, 3, 10),
        now: DateTime(2025, 3, 15),
      );
      expect(cost, 0);
    });

    test('returns 0 within 1-day grace period', () {
      final cost = service.calculateEarlyUnlockCost(
        plannedStart: DateTime(2025, 3, 11),
        now: DateTime(2025, 3, 10),
      );
      expect(cost, 0);
    });

    test('returns 5 gold for 2 days early (1 paid day)', () {
      final cost = service.calculateEarlyUnlockCost(
        plannedStart: DateTime(2025, 3, 12),
        now: DateTime(2025, 3, 10),
      );
      expect(cost, 5);
    });

    test('returns 30 gold for 7 days early (6 paid days)', () {
      final cost = service.calculateEarlyUnlockCost(
        plannedStart: DateTime(2025, 3, 17),
        now: DateTime(2025, 3, 10),
      );
      expect(cost, 30);
    });

    test('returns 95 gold for 20 days early (19 paid days)', () {
      final cost = service.calculateEarlyUnlockCost(
        plannedStart: DateTime(2025, 1, 30),
        now: DateTime(2025, 1, 10),
      );
      expect(cost, 95);
    });
  });
}
