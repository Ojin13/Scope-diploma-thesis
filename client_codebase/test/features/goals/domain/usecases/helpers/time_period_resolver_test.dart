import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/time_period/domain/services/child_time_period_resolver.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/utils/result.dart';

void main() {
  group('resolveTimePeriodDate', () {
    group('type hierarchy validation', () {
      test('succeeds when child type is smaller than parent type', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 0,
        );

        expect(result, isA<Success<DateTime>>());
      });

      test('succeeds when child type equals parent type with offset 0', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 6),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.month,
          childOffset: 0,
        );

        expect(result, isA<Success<DateTime>>());
      });

      test('fails when child type is larger than parent type', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 6),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.year,
          childOffset: 0,
        );

        expect(result, isA<Failure<DateTime>>());
      });

      test('fails when week child in day parent', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 6, 15),
          parentPeriodType: TimePeriodType.day,
          childPeriodType: TimePeriodType.week,
          childOffset: 0,
        );

        expect(result, isA<Failure<DateTime>>());
      });
    });

    group('same type with offset', () {
      test('succeeds with same type and non-zero offset', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 6),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.month,
          childOffset: 2,
        );

        expect(result, isA<Success<DateTime>>());
        expect((result as Success<DateTime>).value, DateTime(2025, 8));
      });

      test('returns anchor when same type with offset 0', () {
        final anchor = DateTime(2025, 6, 15);
        final result = resolveTimePeriodDate(
          anchor: anchor,
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.month,
          childOffset: 0,
        );

        expect(result, isA<Success<DateTime>>());
        expect((result as Success<DateTime>).value, anchor);
      });
    });

    group('negative offset', () {
      test('fails with negative offset', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: -1,
        );

        expect(result, isA<Failure<DateTime>>());
      });
    });

    group('day offsets', () {
      test('day offset 0-6 succeeds within a week parent', () {
        final anchor = DateTime(2025, 6, 16);

        for (var offset = 0; offset <= 6; offset++) {
          final result = resolveTimePeriodDate(
            anchor: anchor,
            parentPeriodType: TimePeriodType.week,
            childPeriodType: TimePeriodType.day,
            childOffset: offset,
          );

          expect(result, isA<Success<DateTime>>(), reason: 'offset $offset');
        }
      });

      test('day offset 7 succeeds and spills past week boundary', () {
        final anchor = DateTime(2025, 6, 16);
        final result = resolveTimePeriodDate(
          anchor: anchor,
          parentPeriodType: TimePeriodType.week,
          childPeriodType: TimePeriodType.day,
          childOffset: 7,
        );

        expect(result, isA<Success<DateTime>>());
        expect((result as Success<DateTime>).value, DateTime(2025, 6, 23));
      });
    });

    group('week offsets', () {
      test('week offset within month calculates correctly', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 3),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.week,
          childOffset: 1,
        );

        expect(result, isA<Success<DateTime>>());
        expect((result as Success<DateTime>).value, DateTime(2025, 3, 8));
      });

      test('week offset spills past month boundary', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 2, 15),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.week,
          childOffset: 3,
        );

        expect(result, isA<Success<DateTime>>());
        expect((result as Success<DateTime>).value, DateTime(2025, 3, 8));
      });
    });

    group('month offsets', () {
      test('month offset 0-11 succeeds within a year parent', () {
        final anchor = DateTime(2025);

        for (var offset = 0; offset <= 11; offset++) {
          final result = resolveTimePeriodDate(
            anchor: anchor,
            parentPeriodType: TimePeriodType.year,
            childPeriodType: TimePeriodType.month,
            childOffset: offset,
          );

          expect(result, isA<Success<DateTime>>(), reason: 'offset $offset');
        }
      });

      test('month offset 12 succeeds and spills past year boundary', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 12,
        );

        expect(result, isA<Success<DateTime>>());
        expect((result as Success<DateTime>).value, DateTime(2026));
      });
    });

    group('correct date calculation', () {
      test('month offset within year calculates correct month', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 2,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 3));
      });

      test('day offset within month calculates correct date', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 2),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.day,
          childOffset: 14,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 2, 15));
      });

      test('day offset within year calculates correct date', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.day,
          childOffset: 31,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 2));
      });

      test('week offset within year calculates correct date', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.week,
          childOffset: 4,
        );

        expect(
          (result as Success<DateTime>).value,
          DateTime(2025, 1, 29),
        );
      });
    });

    group('spillage', () {
      test('day offset spills past Feb non-leap boundary', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 2),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.day,
          childOffset: 28,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 3));
      });

      test('day offset 28 within Feb leap year stays in Feb', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2024, 2),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.day,
          childOffset: 28,
        );

        expect((result as Success<DateTime>).value, DateTime(2024, 2, 29));
      });

      test('mid-month anchor with week offsets spills correctly', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 1, 29),
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.week,
          childOffset: 2,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 2, 12));
      });
    });

    group('month day clamping', () {
      test('Jan 31 + 1 month clamps to Feb 28 in non-leap year', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 1, 31),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 1,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 2, 28));
      });

      test('Jan 31 + 1 month clamps to Feb 29 in leap year', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2024, 1, 31),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 1,
        );

        expect((result as Success<DateTime>).value, DateTime(2024, 2, 29));
      });

      test('Jan 31 + 3 months clamps to Apr 30', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 1, 31),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 3,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 4, 30));
      });

      test('Mar 31 + 1 month clamps to Apr 30', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 3, 31),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 1,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 4, 30));
      });

      test('month offset with day 28 or less is not affected', () {
        final result = resolveTimePeriodDate(
          anchor: DateTime(2025, 1, 28),
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 1,
        );

        expect((result as Success<DateTime>).value, DateTime(2025, 2, 28));
      });
    });

    group('hierarchical resolution', () {
      test('yearly -> monthly -> weekly resolves correctly', () {
        final anchor = DateTime(2025, 1, 29);
        final monthResult = resolveTimePeriodDate(
          anchor: anchor,
          parentPeriodType: TimePeriodType.year,
          childPeriodType: TimePeriodType.month,
          childOffset: 2,
        );

        expect(monthResult, isA<Success<DateTime>>());
        final marchDate = (monthResult as Success<DateTime>).value;
        expect(marchDate, DateTime(2025, 3, 29));

        final weekResult = resolveTimePeriodDate(
          anchor: marchDate,
          parentPeriodType: TimePeriodType.month,
          childPeriodType: TimePeriodType.week,
          childOffset: 1,
        );

        expect(weekResult, isA<Success<DateTime>>());
        final weekDate = (weekResult as Success<DateTime>).value;
        // Duration addition can shift by 1h at DST boundaries, so compare parts.
        expect(weekDate.year, 2025);
        expect(weekDate.month, 4);
        expect(weekDate.day, 5);
      });
    });
  });
}
