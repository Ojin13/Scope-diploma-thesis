import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

void main() {
  final testDate = DateTime(2025, 6, 18, 10, 30, 45, 123);

  setUp(() {
    MockableDate.setTestNow(testDate);
  });

  tearDown(MockableDate.resetTestNow);

  group('getStartOfDay', () {
    test('returns midnight of same day', () {
      final date = DateTime(2025, 6, 18, 14, 30, 45, 500);
      final result = date.getStartOfDay();
      expect(result, DateTime(2025, 6, 18));
    });

    test('already at midnight returns same', () {
      final date = DateTime(2025, 6, 18);
      expect(date.getStartOfDay(), DateTime(2025, 6, 18));
    });
  });

  group('getEndOfDay', () {
    test('returns 23:59:59.999 of same day', () {
      final date = DateTime(2025, 6, 18, 10);
      final result = date.getEndOfDay();
      expect(result, DateTime(2025, 6, 18, 23, 59, 59, 999));
    });
  });

  group('getStartOfWeek', () {
    test('Wednesday returns previous Monday', () {
      final date = DateTime(2025, 6, 18, 14, 30);
      final result = date.getStartOfWeek();
      expect(result, DateTime(2025, 6, 16));
    });

    test('Monday returns same Monday', () {
      final date = DateTime(2025, 6, 16, 12);
      final result = date.getStartOfWeek();
      expect(result, DateTime(2025, 6, 16));
    });

    test('Sunday returns Monday of same week', () {
      final date = DateTime(2025, 6, 22, 20);
      final result = date.getStartOfWeek();
      expect(result, DateTime(2025, 6, 16));
    });
  });

  group('getEndOfWeek', () {
    test('Wednesday returns Sunday end of day', () {
      final date = DateTime(2025, 6, 18);
      final result = date.getEndOfWeek();
      expect(result, DateTime(2025, 6, 22, 23, 59, 59, 999));
    });

    test('Sunday returns same Sunday end of day', () {
      final date = DateTime(2025, 6, 22);
      final result = date.getEndOfWeek();
      expect(result, DateTime(2025, 6, 22, 23, 59, 59, 999));
    });
  });

  group('getStartOfMonth', () {
    test('returns first day of month at midnight', () {
      final date = DateTime(2025, 6, 18);
      expect(date.getStartOfMonth(), DateTime(2025, 6));
    });
  });

  group('getEndOfMonth', () {
    test('June has 30 days', () {
      final date = DateTime(2025, 6, 15);
      expect(date.getEndOfMonth(), DateTime(2025, 6, 30, 23, 59, 59, 999));
    });

    test('February non-leap year has 28 days', () {
      final date = DateTime(2025, 2, 10);
      expect(date.getEndOfMonth(), DateTime(2025, 2, 28, 23, 59, 59, 999));
    });

    test('February leap year has 29 days', () {
      final date = DateTime(2024, 2, 10);
      expect(date.getEndOfMonth(), DateTime(2024, 2, 29, 23, 59, 59, 999));
    });

    test('December has 31 days', () {
      final date = DateTime(2025, 12, 5);
      expect(date.getEndOfMonth(), DateTime(2025, 12, 31, 23, 59, 59, 999));
    });
  });

  group('getStartOfYear', () {
    test('returns January 1st at midnight', () {
      final date = DateTime(2025, 6, 18);
      expect(date.getStartOfYear(), DateTime(2025));
    });
  });

  group('getEndOfYear', () {
    test('returns December 31st end of day', () {
      final date = DateTime(2025, 6, 18);
      expect(date.getEndOfYear(), DateTime(2025, 12, 31, 23, 59, 59, 999));
    });
  });

  group('isBetween', () {
    final start = DateTime(2025, 6, 10);
    final end = DateTime(2025, 6, 20);

    test('returns true when inside range', () {
      expect(DateTime(2025, 6, 15).isBetween(start: start, end: end), isTrue);
    });

    test('returns true on start boundary', () {
      expect(DateTime(2025, 6, 10).isBetween(start: start, end: end), isTrue);
    });

    test('returns true on end boundary', () {
      expect(DateTime(2025, 6, 20).isBetween(start: start, end: end), isTrue);
    });

    test('returns false when before range', () {
      expect(DateTime(2025, 6, 9).isBetween(start: start, end: end), isFalse);
    });

    test('returns false when after range', () {
      expect(DateTime(2025, 6, 21).isBetween(start: start, end: end), isFalse);
    });
  });

  group('isSameDay', () {
    test('same date different time returns true', () {
      final a = DateTime(2025, 6, 18, 10);
      final b = DateTime(2025, 6, 18, 22, 30);
      expect(a.isSameDay(b), isTrue);
    });

    test('different date returns false', () {
      final a = DateTime(2025, 6, 18);
      final b = DateTime(2025, 6, 19);
      expect(a.isSameDay(b), isFalse);
    });
  });

  group('isBeforeThisDay', () {
    test('yesterday returns true', () {
      expect(DateTime(2025, 6, 17).isBeforeThisDay(), isTrue);
    });

    test('today returns false', () {
      expect(DateTime(2025, 6, 18).isBeforeThisDay(), isFalse);
    });

    test('tomorrow returns false', () {
      expect(DateTime(2025, 6, 19).isBeforeThisDay(), isFalse);
    });
  });

  group('isAfterOrSame', () {
    final ref = DateTime(2025, 6, 18);

    test('after returns true', () {
      expect(DateTime(2025, 6, 19).isAfterOrSame(ref), isTrue);
    });

    test('same returns true', () {
      expect(DateTime(2025, 6, 18).isAfterOrSame(ref), isTrue);
    });

    test('before returns false', () {
      expect(DateTime(2025, 6, 17).isAfterOrSame(ref), isFalse);
    });
  });

  group('isBeforeOrSame', () {
    final ref = DateTime(2025, 6, 18);

    test('before returns true', () {
      expect(DateTime(2025, 6, 17).isBeforeOrSame(ref), isTrue);
    });

    test('same returns true', () {
      expect(DateTime(2025, 6, 18).isBeforeOrSame(ref), isTrue);
    });

    test('after returns false', () {
      expect(DateTime(2025, 6, 19).isBeforeOrSame(ref), isFalse);
    });
  });

  group('isTomorrowOrFurther', () {
    test('today returns false', () {
      expect(DateTime(2025, 6, 18).isTomorrowOrFurther(), isFalse);
    });

    test('tomorrow returns true', () {
      expect(DateTime(2025, 6, 19).isTomorrowOrFurther(), isTrue);
    });

    test('day after tomorrow returns true', () {
      expect(DateTime(2025, 6, 20).isTomorrowOrFurther(), isTrue);
    });

    test('yesterday returns false', () {
      expect(DateTime(2025, 6, 17).isTomorrowOrFurther(), isFalse);
    });
  });

  group('isYesterdayOrEarlier', () {
    test('yesterday returns true', () {
      expect(DateTime(2025, 6, 17).isYesterdayOrEarlier(), isTrue);
    });

    test('today returns false', () {
      expect(DateTime(2025, 6, 18, 10).isYesterdayOrEarlier(), isFalse);
    });

    test('tomorrow returns false', () {
      expect(DateTime(2025, 6, 19).isYesterdayOrEarlier(), isFalse);
    });
  });

  group('isInSameWeekAs', () {
    test('same week returns true', () {
      final wednesday = DateTime(2025, 6, 18);
      final friday = DateTime(2025, 6, 20);
      expect(wednesday.isInSameWeekAs(friday), isTrue);
    });

    test('different week returns false', () {
      final wednesday = DateTime(2025, 6, 18);
      final nextMonday = DateTime(2025, 6, 23);
      expect(wednesday.isInSameWeekAs(nextMonday), isFalse);
    });
  });

  group('isInSameMonthAs', () {
    test('same month returns true', () {
      expect(
        DateTime(2025, 6).isInSameMonthAs(DateTime(2025, 6, 30)),
        isTrue,
      );
    });

    test('different month returns false', () {
      expect(
        DateTime(2025, 6).isInSameMonthAs(DateTime(2025, 7)),
        isFalse,
      );
    });

    test('same month different year returns false', () {
      expect(
        DateTime(2025, 6).isInSameMonthAs(DateTime(2024, 6)),
        isFalse,
      );
    });
  });

  group('getDayShortcut', () {
    test('Monday returns Mo', () {
      expect(DateTime(2025, 6, 16).getDayShortcut(), 'Mo');
    });

    test('Sunday returns Su', () {
      expect(DateTime(2025, 6, 22).getDayShortcut(), 'Su');
    });

    test('Wednesday returns We', () {
      expect(DateTime(2025, 6, 18).getDayShortcut(), 'We');
    });
  });

  group('getDayName', () {
    test('Monday returns full name', () {
      expect(DateTime(2025, 6, 16).getDayName(), 'Monday');
    });

    test('Sunday returns full name', () {
      expect(DateTime(2025, 6, 22).getDayName(), 'Sunday');
    });
  });

  group('getMonthName', () {
    test('January', () {
      expect(DateTime(2025).getMonthName(), 'January');
    });

    test('December', () {
      expect(DateTime(2025, 12).getMonthName(), 'December');
    });

    test('June', () {
      expect(DateTime(2025, 6).getMonthName(), 'June');
    });
  });

  group('getReadableWeekRange', () {
    test('week within same month', () {
      final date = DateTime(2025, 6, 18);
      expect(date.getReadableWeekRange(), '16. June - 22. June 2025');
    });

    test('week crossing month boundary', () {
      final date = DateTime(2025, 6, 30);
      expect(date.getReadableWeekRange(), '30. June - 6. July 2025');
    });
  });

  group('toReadableDate', () {
    test('formats correctly', () {
      expect(DateTime(2024, 1, 19).toReadableDate(), '19. January 2024');
    });
  });

  group('toShortReadableDate', () {
    test('formats with 3-letter month', () {
      expect(DateTime(2024, 1, 19).toShortReadableDate(), '19. Jan 2024');
    });

    test('September abbreviated to Sep', () {
      expect(DateTime(2025, 9, 5).toShortReadableDate(), '5. Sep 2025');
    });
  });

  group('toReadableHourMinute', () {
    test('afternoon time', () {
      expect(DateTime(2025, 1, 1, 14, 30).toReadableHourMinute(), '14:30');
    });

    test('pads single-digit hour and minute', () {
      expect(DateTime(2025, 1, 1, 9, 5).toReadableHourMinute(), '09:05');
    });

    test('midnight', () {
      expect(DateTime(2025).toReadableHourMinute(), '00:00');
    });
  });

  group('toReadableDateWithDay', () {
    test('formats with day name', () {
      expect(
        DateTime(2025, 6, 18).toReadableDateWithDay(),
        'Wednesday, 18. June',
      );
    });
  });

  group('toReadableNumberDate', () {
    test('formats with number month', () {
      expect(DateTime(2024, 1, 19).toReadableNumberDate(), '19.1. 2024');
    });
  });

  group('toReadableDateByTimePeriodType', () {
    test('day format', () {
      expect(
        DateTime(
          2024,
          1,
          19,
        ).toReadableDateByTimePeriodType(TimePeriodType.day),
        '19. January 2024',
      );
    });

    test('week format', () {
      final result = DateTime(
        2025,
        6,
        18,
      ).toReadableDateByTimePeriodType(TimePeriodType.week);
      expect(result, '16. June - 22. June 2025');
    });

    test('month format', () {
      expect(
        DateTime(
          2025,
          6,
          18,
        ).toReadableDateByTimePeriodType(TimePeriodType.month),
        'June 2025',
      );
    });

    test('year format', () {
      expect(
        DateTime(
          2025,
          6,
          18,
        ).toReadableDateByTimePeriodType(TimePeriodType.year),
        '2025',
      );
    });

    test('with week number', () {
      final result = DateTime(2025, 6, 18).toReadableDateByTimePeriodType(
        TimePeriodType.day,
        showWeekNumber: true,
      );
      expect(result, contains('(Week'));
    });
  });

  group('getIsoWeekYear', () {
    test('mid-year returns calendar year', () {
      expect(DateTime(2025, 6, 18).getIsoWeekYear(), 2025);
    });

    test('Dec 31 2025 (Wednesday) belongs to 2026 Week 1', () {
      expect(DateTime(2025, 12, 31).getIsoWeekYear(), 2026);
    });

    test('Jan 1 2026 (Thursday) belongs to 2026', () {
      expect(DateTime(2026).getIsoWeekYear(), 2026);
    });

    test('Dec 28 2025 (Sunday) still belongs to 2025', () {
      expect(DateTime(2025, 12, 28).getIsoWeekYear(), 2025);
    });
  });

  group('getWeekNumber', () {
    test('first week of 2025', () {
      expect(DateTime(2025).getWeekNumber(), 1);
    });

    test('mid-year date', () {
      final weekNum = DateTime(2025, 6, 18).getWeekNumber();
      expect(weekNum, greaterThan(0));
      expect(weekNum, lessThanOrEqualTo(53));
    });

    test('Dec 31 2025 that belongs to next year week 1', () {
      expect(DateTime(2025, 12, 31).getWeekNumber(), 1);
    });
  });

  group('daysUntil', () {
    test('future date returns positive', () {
      expect(DateTime(2025, 6, 20).daysUntil(), 2);
    });

    test('today returns 0', () {
      expect(DateTime(2025, 6, 18).daysUntil(), 0);
    });

    test('past date returns negative', () {
      expect(DateTime(2025, 6, 16).daysUntil(), -2);
    });
  });

  group('withCurrentTime', () {
    test('preserves date, uses current time', () {
      final selectedDate = DateTime(2025, 7, 4);
      final result = selectedDate.withCurrentTime();

      expect(result.year, 2025);
      expect(result.month, 7);
      expect(result.day, 4);
      expect(result.hour, 10);
      expect(result.minute, 30);
      expect(result.second, 45);
      expect(result.millisecond, 123);
    });
  });

  group('getLastDayOfPreviousMonth', () {
    test('June -> May 31', () {
      expect(DateTime(2025, 6, 15).getLastDayOfPreviousMonth().day, 31);
    });

    test('March -> Feb 28 (non-leap)', () {
      expect(DateTime(2025, 3, 15).getLastDayOfPreviousMonth().day, 28);
    });

    test('March -> Feb 29 (leap year)', () {
      expect(DateTime(2024, 3, 15).getLastDayOfPreviousMonth().day, 29);
    });

    test('January -> Dec 31 of previous year', () {
      final result = DateTime(2025, 1, 15).getLastDayOfPreviousMonth();
      expect(result.year, 2024);
      expect(result.month, 12);
      expect(result.day, 31);
    });
  });

  group('getStartOfPrevMonth', () {
    test('June -> May 1', () {
      final result = DateTime(2025, 6, 18).getStartOfPrevMonth();
      expect(result, DateTime(2025, 5));
    });

    test('January -> December of previous year', () {
      final result = DateTime(2025, 1, 15).getStartOfPrevMonth();
      expect(result, DateTime(2024, 12));
    });
  });

  group('getStartOfTimePeriod', () {
    final date = DateTime(2025, 6, 18, 14, 30);

    test('day', () {
      expect(
        date.getStartOfTimePeriod(TimePeriodType.day),
        DateTime(2025, 6, 18),
      );
    });

    test('week', () {
      expect(
        date.getStartOfTimePeriod(TimePeriodType.week),
        DateTime(2025, 6, 16),
      );
    });

    test('month', () {
      expect(
        date.getStartOfTimePeriod(TimePeriodType.month),
        DateTime(2025, 6),
      );
    });

    test('year', () {
      expect(
        date.getStartOfTimePeriod(TimePeriodType.year),
        DateTime(2025),
      );
    });
  });

  group('getEndOfTimePeriod', () {
    final date = DateTime(2025, 6, 18);

    test('day', () {
      expect(
        date.getEndOfTimePeriod(TimePeriodType.day),
        DateTime(2025, 6, 18, 23, 59, 59, 999),
      );
    });

    test('week', () {
      expect(
        date.getEndOfTimePeriod(TimePeriodType.week),
        DateTime(2025, 6, 22, 23, 59, 59, 999),
      );
    });

    test('month', () {
      expect(
        date.getEndOfTimePeriod(TimePeriodType.month),
        DateTime(2025, 6, 30, 23, 59, 59, 999),
      );
    });

    test('year', () {
      expect(
        date.getEndOfTimePeriod(TimePeriodType.year),
        DateTime(2025, 12, 31, 23, 59, 59, 999),
      );
    });
  });

  group('getStartOfGoalInterval', () {
    final date = DateTime(2025, 6, 18, 14, 30);

    test('perDay', () {
      expect(
        date.getStartOfGoalInterval(GoalIntervalType.perDay),
        DateTime(2025, 6, 18),
      );
    });

    test('perWeek', () {
      expect(
        date.getStartOfGoalInterval(GoalIntervalType.perWeek),
        DateTime(2025, 6, 16),
      );
    });

    test('perMonth', () {
      expect(
        date.getStartOfGoalInterval(GoalIntervalType.perMonth),
        DateTime(2025, 6),
      );
    });
  });

  group('isInSamePeriodAs', () {
    test('day - same day', () {
      expect(
        DateTime(
          2025,
          6,
          18,
          10,
        ).isInSamePeriodAs(DateTime(2025, 6, 18, 20), TimePeriodType.day),
        isTrue,
      );
    });

    test('day - different day', () {
      expect(
        DateTime(
          2025,
          6,
          18,
        ).isInSamePeriodAs(DateTime(2025, 6, 19), TimePeriodType.day),
        isFalse,
      );
    });

    test('week - same week', () {
      expect(
        DateTime(
          2025,
          6,
          16,
        ).isInSamePeriodAs(DateTime(2025, 6, 22), TimePeriodType.week),
        isTrue,
      );
    });

    test('month - same month', () {
      expect(
        DateTime(
          2025,
          6,
        ).isInSamePeriodAs(DateTime(2025, 6, 30), TimePeriodType.month),
        isTrue,
      );
    });

    test('year - same year', () {
      expect(
        DateTime(
          2025,
        ).isInSamePeriodAs(DateTime(2025, 12, 31), TimePeriodType.year),
        isTrue,
      );
    });

    test('year - different year', () {
      expect(
        DateTime(
          2025,
        ).isInSamePeriodAs(DateTime(2024, 12, 31), TimePeriodType.year),
        isFalse,
      );
    });
  });

  group('getFirstWeekOfPeriod', () {
    test('from month returns first Monday that starts within the month', () {
      final result = DateTime(
        2025,
        6,
        15,
      ).getFirstWeekOfPeriod(TimePeriodType.month);
      expect(result, DateTime(2025, 6, 2));
    });

    test('from year returns first Monday that starts within the year', () {
      final result = DateTime(
        2025,
        6,
        15,
      ).getFirstWeekOfPeriod(TimePeriodType.year);
      expect(result, DateTime(2025, 1, 6));
    });

    test('from day returns first Monday on or after the day', () {
      final result = DateTime(
        2025,
        6,
        18,
      ).getFirstWeekOfPeriod(TimePeriodType.day);
      expect(result, DateTime(2025, 6, 23));
    });
  });

  group('getFirstMonthOfPeriod', () {
    test('from year returns January 1st', () {
      final result = DateTime(
        2025,
        6,
        18,
      ).getFirstMonthOfPeriod(TimePeriodType.year);
      expect(result, DateTime(2025));
    });

    test('from month returns start of current month', () {
      final result = DateTime(
        2025,
        6,
        18,
      ).getFirstMonthOfPeriod(TimePeriodType.month);
      expect(result, DateTime(2025, 6));
    });

    test('from day returns start of current month', () {
      final result = DateTime(
        2025,
        6,
        18,
      ).getFirstMonthOfPeriod(TimePeriodType.day);
      expect(result, DateTime(2025, 6));
    });
  });

  group('TimePeriodTypeX.isLargerThan', () {
    test('year is larger than month', () {
      expect(TimePeriodType.year.isLargerThan(TimePeriodType.month), isTrue);
    });

    test('month is larger than week', () {
      expect(TimePeriodType.month.isLargerThan(TimePeriodType.week), isTrue);
    });

    test('week is larger than day', () {
      expect(TimePeriodType.week.isLargerThan(TimePeriodType.day), isTrue);
    });

    test('day is not larger than week', () {
      expect(TimePeriodType.day.isLargerThan(TimePeriodType.week), isFalse);
    });

    test('same type is not larger', () {
      expect(TimePeriodType.month.isLargerThan(TimePeriodType.month), isFalse);
    });
  });
}
