import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/goals/domain/services/goal_period_validation_service.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late GoalPeriodValidationService service;

  setUpAll(initTestEnvironment);

  setUp(() {
    service = GoalPeriodValidationService();
  });

  group('canLinkTaskToGoal', () {
    test('same period type is always valid', () {
      for (final type in TimePeriodType.values) {
        expect(service.canLinkTaskToGoal(type, type), isTrue);
      }
    });

    test('daily task in weekly goal is valid (exception)', () {
      expect(
        service.canLinkTaskToGoal(TimePeriodType.day, TimePeriodType.week),
        isTrue,
      );
    });

    test('weekly task in monthly goal is invalid', () {
      expect(
        service.canLinkTaskToGoal(TimePeriodType.week, TimePeriodType.month),
        isFalse,
      );
    });

    test('monthly task in weekly goal is invalid', () {
      expect(
        service.canLinkTaskToGoal(TimePeriodType.month, TimePeriodType.week),
        isFalse,
      );
    });

    test('daily task in monthly goal is invalid (needs intermediate)', () {
      expect(
        service.canLinkTaskToGoal(TimePeriodType.day, TimePeriodType.month),
        isFalse,
      );
    });
  });

  group('canNestSubGoal', () {
    test('same period type is valid (thematic grouping)', () {
      expect(
        service.canNestSubGoal(TimePeriodType.month, TimePeriodType.month),
        isTrue,
      );
    });

    test('finer child period is valid', () {
      expect(
        service.canNestSubGoal(TimePeriodType.week, TimePeriodType.month),
        isTrue,
      );
      expect(
        service.canNestSubGoal(TimePeriodType.day, TimePeriodType.year),
        isTrue,
      );
    });

    test('coarser child period is invalid', () {
      expect(
        service.canNestSubGoal(TimePeriodType.year, TimePeriodType.month),
        isFalse,
      );
      expect(
        service.canNestSubGoal(TimePeriodType.month, TimePeriodType.week),
        isFalse,
      );
    });
  });

  group('requiredIntermediateSubGoals', () {
    test('returns empty list for same period type', () {
      expect(
        service.requiredIntermediateSubGoals(
          TimePeriodType.month,
          TimePeriodType.month,
        ),
        isEmpty,
      );
    });

    test('returns empty list for daily-in-weekly exception', () {
      expect(
        service.requiredIntermediateSubGoals(
          TimePeriodType.day,
          TimePeriodType.week,
        ),
        isEmpty,
      );
    });

    test('daily task + monthly goal requires [week]', () {
      expect(
        service.requiredIntermediateSubGoals(
          TimePeriodType.day,
          TimePeriodType.month,
        ),
        [TimePeriodType.week],
      );
    });

    test('daily task + yearly goal requires [month, week]', () {
      expect(
        service.requiredIntermediateSubGoals(
          TimePeriodType.day,
          TimePeriodType.year,
        ),
        [TimePeriodType.month, TimePeriodType.week],
      );
    });

    test('weekly task + yearly goal requires [month, week]', () {
      expect(
        service.requiredIntermediateSubGoals(
          TimePeriodType.week,
          TimePeriodType.year,
        ),
        [TimePeriodType.month, TimePeriodType.week],
      );
    });

    test('returns null when task is coarser than goal', () {
      expect(
        service.requiredIntermediateSubGoals(
          TimePeriodType.month,
          TimePeriodType.week,
        ),
        isNull,
      );
    });

    test('returns null when yearly task in monthly goal', () {
      expect(
        service.requiredIntermediateSubGoals(
          TimePeriodType.year,
          TimePeriodType.month,
        ),
        isNull,
      );
    });
  });
}
