import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/services/interval_navigator_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

import '../../../../helpers/builders/habit_builder.dart';
import '../../../../helpers/builders/habit_interval_builder.dart';

void main() {
  late IntervalNavigatorService service;

  setUp(() {
    service = IntervalNavigatorService();
    MockableDate.setTestNow(DateTime(2025, 7, 16)); // Wednesday
  });

  tearDown(MockableDate.resetTestNow);

  group('getPeriodBoundaries', () {
    test('returns start and end of day for day interval', () {
      final date = DateTime(2025, 7, 16, 10, 30);

      final result = service.getPeriodBoundaries(date, TimePeriodType.day);

      expect(result.start, equals(DateTime(2025, 7, 16)));
      expect(result.end, equals(DateTime(2025, 7, 16, 23, 59, 59, 999)));
    });

    test('returns Monday to Sunday for week interval', () {
      // 2025-07-16 is a Wednesday
      final date = DateTime(2025, 7, 16);

      final result = service.getPeriodBoundaries(date, TimePeriodType.week);

      // Monday of that week is July 14
      expect(result.start, equals(DateTime(2025, 7, 14)));
      // Sunday of that week is July 20
      expect(result.end, equals(DateTime(2025, 7, 20, 23, 59, 59, 999)));
    });

    test('returns 1st to last day of month for month interval', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getPeriodBoundaries(date, TimePeriodType.month);

      expect(result.start, equals(DateTime(2025, 7)));
      expect(result.end, equals(DateTime(2025, 7, 31, 23, 59, 59, 999)));
    });

    test('returns Jan 1 to Dec 31 for year interval', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getPeriodBoundaries(date, TimePeriodType.year);

      expect(result.start, equals(DateTime(2025)));
      expect(result.end, equals(DateTime(2025, 12, 31, 23, 59, 59, 999)));
    });
  });

  group('isHabitActiveOnDate', () {
    test('returns true on weekday matching showHabitOnDays [1,3,5]', () {
      // Mon=1, Wed=3, Fri=5
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,3,5')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // 2025-07-16 is Wednesday (weekday=3)
      final result = service.isHabitActiveOnDate(habit, DateTime(2025, 7, 16));

      expect(result, isTrue);
    });

    test('returns false on non-matching weekday (Tuesday=2)', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,3,5')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // 2025-07-15 is Tuesday (weekday=2)
      final result = service.isHabitActiveOnDate(habit, DateTime(2025, 7, 15));

      expect(result, isFalse);
    });

    test('returns false before habit startDate', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 7, 10))
          .withCreatedAt(DateTime(2025, 7, 10))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 7, 10))
          .withEndDate(DateTime(2025, 8, 10))
          .withIntervals([interval])
          .build();

      // Date before the interval startDate
      final result = service.isHabitActiveOnDate(habit, DateTime(2025, 7, 5));

      expect(result, isFalse);
    });

    test('returns false after habit endDate', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withEndDate(DateTime(2025, 7, 10))
          .withIntervals([interval])
          .build();

      // Date after habit endDate
      final result = service.isHabitActiveOnDate(habit, DateTime(2025, 7, 15));

      expect(result, isFalse);
    });

    test('returns false before interval createdAt within date range', () {
      // Interval starts June 1 but was created on June 10
      // Habit should not be active on June 5 (within range but before createdAt)
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6, 10))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // June 5 is within startDate range but before createdAt
      final result = service.isHabitActiveOnDate(habit, DateTime(2025, 6, 5));

      expect(result, isFalse);
    });

    test('returns true on matching day-of-month for monthly show type', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.monthly)
          .withShowHabitOnDays('1,15')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // July 15 -> day=15, should match
      final result = service.isHabitActiveOnDate(habit, DateTime(2025, 7, 15));

      expect(result, isTrue);
    });
  });

  group('getNextActiveDay', () {
    test('daily Mon/Wed/Fri habit: next from Monday is Wednesday', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,3,5')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // 2025-07-14 is Monday
      final result = service.getNextActiveDay(habit, DateTime(2025, 7, 14));

      // Next active day should be Wednesday July 16 (weekday=3)
      expect(result, equals(DateTime(2025, 7, 16)));
    });

    test('returns null when exceeding habit endDate', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,3,5')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withEndDate(DateTime(2025, 7, 15))
          .withIntervals([interval])
          .build();

      // From Tuesday July 15 (end date), next Mon/Wed/Fri would be July 16
      // but that exceeds endDate
      final result = service.getNextActiveDay(habit, DateTime(2025, 7, 15));

      expect(result, isNull);
    });

    test('monthly habit with [1,15]: next from 15th is 1st of next month', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.monthly)
          .withShowHabitOnDays('1,15')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // From July 15, next active day should be August 1
      final result = service.getNextActiveDay(habit, DateTime(2025, 7, 15));

      expect(result, equals(DateTime(2025, 8)));
    });
  });

  group('getPreviousActiveDay', () {
    test('daily Mon/Wed/Fri habit: previous from Wednesday is Monday', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,3,5')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // 2025-07-16 is Wednesday
      final result = service.getPreviousActiveDay(habit, DateTime(2025, 7, 16));

      // Previous active day should be Monday July 14 (weekday=1)
      expect(result, equals(DateTime(2025, 7, 14)));
    });

    test('returns null before habit startDate', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,3,5')
          .withStartDate(DateTime(2025, 7, 14))
          .withCreatedAt(DateTime(2025, 7, 14))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 7, 14))
          .withIntervals([interval])
          .build();

      // From Monday July 14 (start date), previous day would be before start
      final result = service.getPreviousActiveDay(habit, DateTime(2025, 7, 14));

      expect(result, isNull);
    });
  });

  group('getIntervalDays', () {
    test('parses "1,3,5" for daily interval into [1,3,5]', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,3,5')
          .build();

      final result = service.getIntervalDays(interval);

      expect(result, equals([1, 3, 5]));
    });

    test('throws ArgumentError on invalid daily value > 7', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,8')
          .build();

      expect(
        () => service.getIntervalDays(interval),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('throws ArgumentError on invalid monthly value > 31', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.monthly)
          .withShowHabitOnDays('1,32')
          .build();

      expect(
        () => service.getIntervalDays(interval),
        throwsA(isA<ArgumentError>()),
      );
    });
  });

  group('canGoToPreviousInterval', () {
    test('returns true when previous active day exists for day interval', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // July 16 (Wednesday) has previous days available
      final result = service.canGoToPreviousInterval(
        habit,
        TimePeriodType.day,
        DateTime(2025, 7, 16),
      );

      expect(result, isTrue);
    });

    test('returns false when at habit start date for day interval', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 7, 16))
          .withCreatedAt(DateTime(2025, 7, 16))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 7, 16))
          .withIntervals([interval])
          .build();

      // At start date, no previous day exists
      final result = service.canGoToPreviousInterval(
        habit,
        TimePeriodType.day,
        DateTime(2025, 7, 16),
      );

      expect(result, isFalse);
    });

    test('returns false when previous week is before habit start', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 7, 14))
          .withCreatedAt(DateTime(2025, 7, 14))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 7, 14))
          .withIntervals([interval])
          .build();

      // Habit starts July 14 (Monday), current week is July 14-20
      // Previous week (July 7-13) is before habit start
      final result = service.canGoToPreviousInterval(
        habit,
        TimePeriodType.week,
        DateTime(2025, 7, 16),
      );

      expect(result, isFalse);
    });
  });

  group('canGoToNextInterval', () {
    test('returns true when next active day exists and is not in future', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // July 15 is before today (July 16), so next day July 16 is not future
      final result = service.canGoToNextInterval(
        habit,
        TimePeriodType.day,
        DateTime(2025, 7, 15),
      );

      expect(result, isTrue);
    });

    test('returns false when next day would be in the future', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withIntervals([interval])
          .build();

      // Today is July 16, next day from July 16 = July 17 which is future
      final result = service.canGoToNextInterval(
        habit,
        TimePeriodType.day,
        DateTime(2025, 7, 16),
      );

      expect(result, isFalse);
    });

    test('returns false when habit has ended', () {
      final interval = HabitIntervalBuilder()
          .withShowHabitIntervalType(ShowHabitIntervalType.daily)
          .withShowHabitOnDays('1,2,3,4,5,6,7')
          .withStartDate(DateTime(2025, 6))
          .withCreatedAt(DateTime(2025, 6))
          .build();
      final habit = HabitBuilder()
          .withStartDate(DateTime(2025, 6))
          .withEndDate(DateTime(2025, 7, 10))
          .withIntervals([interval])
          .build();

      // Habit ended July 10, next day from July 10 is July 11 = past end
      final result = service.canGoToNextInterval(
        habit,
        TimePeriodType.day,
        DateTime(2025, 7, 10),
      );

      expect(result, isFalse);
    });
  });

  group('getNextIntervalDate', () {
    test('day: advances by 1 day', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getNextIntervalDate(date, TimePeriodType.day);

      expect(result, equals(DateTime(2025, 7, 17)));
    });

    test('week: advances by 7 days', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getNextIntervalDate(date, TimePeriodType.week);

      expect(result, equals(DateTime(2025, 7, 23)));
    });

    test('month: advances by 1 month', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getNextIntervalDate(date, TimePeriodType.month);

      expect(result, equals(DateTime(2025, 8, 16)));
    });

    test('year: advances by 1 year', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getNextIntervalDate(date, TimePeriodType.year);

      expect(result, equals(DateTime(2026, 7, 16)));
    });

    test('Jan 31 + 1 month overflows to March 3 (Dart auto-correction)', () {
      final date = DateTime(2025, 1, 31);

      final result = service.getNextIntervalDate(date, TimePeriodType.month);

      // DateTime(2025, 2, 31) auto-corrects to March 3
      expect(result, equals(DateTime(2025, 3, 3)));
    });

    test('Feb 28 + 1 month goes to March 28', () {
      final date = DateTime(2025, 2, 28);

      final result = service.getNextIntervalDate(date, TimePeriodType.month);

      expect(result, equals(DateTime(2025, 3, 28)));
    });
  });

  group('getPreviousIntervalDate', () {
    test('day: goes back 1 day', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getPreviousIntervalDate(date, TimePeriodType.day);

      expect(result, equals(DateTime(2025, 7, 15)));
    });

    test('week: goes back 7 days', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getPreviousIntervalDate(date, TimePeriodType.week);

      expect(result, equals(DateTime(2025, 7, 9)));
    });

    test('month: goes back 1 month', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getPreviousIntervalDate(
        date,
        TimePeriodType.month,
      );

      expect(result, equals(DateTime(2025, 6, 16)));
    });

    test('year: goes back 1 year', () {
      final date = DateTime(2025, 7, 16);

      final result = service.getPreviousIntervalDate(date, TimePeriodType.year);

      expect(result, equals(DateTime(2024, 7, 16)));
    });

    test('March 31 - 1 month overflows to March 3 (Dart auto-correction)', () {
      final date = DateTime(2025, 3, 31);

      final result = service.getPreviousIntervalDate(
        date,
        TimePeriodType.month,
      );

      // DateTime(2025, 2, 31) auto-corrects to March 3
      expect(result, equals(DateTime(2025, 3, 3)));
    });
  });
}
