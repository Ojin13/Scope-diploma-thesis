import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/journal/domain/services/retrospection_availability_service.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

void main() {
  tearDown(MockableDate.resetTestNow);

  group('isAvailable', () {
    group('day', () {
      test('is always available', () {
        MockableDate.setTestNow(DateTime(2026, 3, 24));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.day,
            periodStart: DateTime(2026, 3, 24),
          ),
          isTrue,
        );
      });

      test('is available even for a past day', () {
        MockableDate.setTestNow(DateTime(2026, 3, 25));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.day,
            periodStart: DateTime(2026, 3, 24),
          ),
          isTrue,
        );
      });
    });

    group('week', () {
      test('is not available before Saturday', () {
        MockableDate.setTestNow(DateTime(2026, 3, 23));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.week,
            periodStart: DateTime(2026, 3, 23),
          ),
          isFalse,
        );
      });

      test('is not available on Friday', () {
        MockableDate.setTestNow(DateTime(2026, 3, 27));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.week,
            periodStart: DateTime(2026, 3, 23),
          ),
          isFalse,
        );
      });

      test('is available on Saturday', () {
        MockableDate.setTestNow(DateTime(2026, 3, 28));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.week,
            periodStart: DateTime(2026, 3, 23),
          ),
          isTrue,
        );
      });

      test('is available on Sunday', () {
        MockableDate.setTestNow(DateTime(2026, 3, 29));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.week,
            periodStart: DateTime(2026, 3, 23),
          ),
          isTrue,
        );
      });
    });

    group('month', () {
      test('is not available at start of month', () {
        MockableDate.setTestNow(DateTime(2026, 3));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.month,
            periodStart: DateTime(2026, 3),
          ),
          isFalse,
        );
      });

      test('is available from the last week of the month', () {
        MockableDate.setTestNow(DateTime(2026, 3, 30));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.month,
            periodStart: DateTime(2026, 3),
          ),
          isTrue,
        );
      });

      test('is not available the day before the last week starts', () {
        MockableDate.setTestNow(DateTime(2026, 3, 29));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.month,
            periodStart: DateTime(2026, 3),
          ),
          isFalse,
        );
      });
    });

    group('year', () {
      test('is not available before December', () {
        MockableDate.setTestNow(DateTime(2026, 11, 30));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.year,
            periodStart: DateTime(2026),
          ),
          isFalse,
        );
      });

      test('is available from December 1st', () {
        MockableDate.setTestNow(DateTime(2026, 12));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.year,
            periodStart: DateTime(2026),
          ),
          isTrue,
        );
      });

      test('is available in late December', () {
        MockableDate.setTestNow(DateTime(2026, 12, 31));
        expect(
          RetrospectionAvailabilityService.isAvailable(
            type: TimePeriodType.year,
            periodStart: DateTime(2026),
          ),
          isTrue,
        );
      });
    });
  });

  group('getRetrospectionDisplayName', () {
    test('returns correct names for each period type', () {
      expect(
        RetrospectionAvailabilityService.getRetrospectionDisplayName(
          TimePeriodType.day,
        ),
        'Daily Reflection',
      );
      expect(
        RetrospectionAvailabilityService.getRetrospectionDisplayName(
          TimePeriodType.week,
        ),
        'Week Review',
      );
      expect(
        RetrospectionAvailabilityService.getRetrospectionDisplayName(
          TimePeriodType.month,
        ),
        'Monthly Lookback',
      );
      expect(
        RetrospectionAvailabilityService.getRetrospectionDisplayName(
          TimePeriodType.year,
        ),
        'Year Retrospection',
      );
    });
  });

  group('getAvailableFromDate', () {
    test('day returns the start of that day', () {
      final result = RetrospectionAvailabilityService.getAvailableFromDate(
        type: TimePeriodType.day,
        periodStart: DateTime(2026, 3, 24),
      );
      expect(result, DateTime(2026, 3, 24));
    });

    test('week returns Saturday of that week', () {
      final result = RetrospectionAvailabilityService.getAvailableFromDate(
        type: TimePeriodType.week,
        periodStart: DateTime(2026, 3, 25),
      );
      expect(result, DateTime(2026, 3, 28));
    });

    test('year returns December 1st', () {
      final result = RetrospectionAvailabilityService.getAvailableFromDate(
        type: TimePeriodType.year,
        periodStart: DateTime(2026, 6, 15),
      );
      expect(result, DateTime(2026, 12));
    });
  });
}
