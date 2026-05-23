import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/services/habit_completion_cost_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

void main() {
  setUp(() {
    MockableDate.setTestNow(DateTime(2025, 6, 15, 12, 30));
  });

  tearDown(MockableDate.resetTestNow);

  group('HabitCompletionCostService.calculateCost', () {
    test("returns 0 for today's date regardless of level", () {
      final today = DateTime(2025, 6, 15);

      expect(HabitCompletionCostService.calculateCost(today, 1), 0);
      expect(HabitCompletionCostService.calculateCost(today, 50), 0);
    });

    test('returns 0 for a future date regardless of level', () {
      final futureDate = DateTime(2025, 6, 20);

      expect(HabitCompletionCostService.calculateCost(futureDate, 1), 0);
      expect(HabitCompletionCostService.calculateCost(futureDate, 50), 0);
    });

    test('returns 0 when selected date is today with non-zero time', () {
      final todayLateEvening = DateTime(2025, 6, 15, 23, 59, 59);

      final cost = HabitCompletionCostService.calculateCost(
        todayLateEvening,
        10,
      );

      expect(cost, 0);
    });

    test('applies the 10g floor for a level-1 user logging yesterday', () {
      final yesterday = DateTime(2025, 6, 14);

      final cost = HabitCompletionCostService.calculateCost(yesterday, 1);

      expect(cost, greaterThanOrEqualTo(10));
    });

    test('rounds cost up to the nearest 10', () {
      final yesterday = DateTime(2025, 6, 14);

      for (var level = 1; level <= 50; level += 5) {
        final cost = HabitCompletionCostService.calculateCost(
          yesterday,
          level,
        );
        expect(
          cost % 10,
          0,
          reason: 'cost $cost at level $level should be divisible by 10',
        );
      }
    });

    test('scales monotonically with avatar level', () {
      final tenDaysAgo = DateTime(2025, 6, 5);

      final costLevel1 = HabitCompletionCostService.calculateCost(
        tenDaysAgo,
        1,
      );
      final costLevel20 = HabitCompletionCostService.calculateCost(
        tenDaysAgo,
        20,
      );
      final costLevel50 = HabitCompletionCostService.calculateCost(
        tenDaysAgo,
        50,
      );

      expect(costLevel1, lessThanOrEqualTo(costLevel20));
      expect(costLevel20, lessThan(costLevel50));
    });

    test('scales monotonically with days in the past', () {
      const level = 25;
      final oneDay = HabitCompletionCostService.calculateCost(
        DateTime(2025, 6, 14),
        level,
      );
      final fiveDays = HabitCompletionCostService.calculateCost(
        DateTime(2025, 6, 10),
        level,
      );
      final thirtyDays = HabitCompletionCostService.calculateCost(
        DateTime(2025, 5, 16),
        level,
      );

      expect(oneDay, lessThan(fiveDays));
      expect(fiveDays, lessThan(thirtyDays));
    });
  });
}
