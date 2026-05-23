import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/utils/time_span_generator.dart';

void main() {
  group('generateDaysInRange', () {
    test('same day returns single element', () {
      final start = DateTime(2025, 6, 18);
      final end = DateTime(2025, 6, 18);
      final result = TimeSpanGenerator.generateDaysInRange(start, end);

      expect(result, hasLength(1));
      expect(result.first, DateTime(2025, 6, 18));
    });

    test('3-day range returns 3 elements', () {
      final start = DateTime(2025, 6, 18);
      final end = DateTime(2025, 6, 20);
      final result = TimeSpanGenerator.generateDaysInRange(start, end);

      expect(result, hasLength(3));
      expect(result[0], DateTime(2025, 6, 18));
      expect(result[1], DateTime(2025, 6, 19));
      expect(result[2], DateTime(2025, 6, 20));
    });

    test('cross-month boundary', () {
      final start = DateTime(2025, 6, 29);
      final end = DateTime(2025, 7, 2);
      final result = TimeSpanGenerator.generateDaysInRange(start, end);

      expect(result, hasLength(4));
      expect(result[0], DateTime(2025, 6, 29));
      expect(result[1], DateTime(2025, 6, 30));
      expect(result[2], DateTime(2025, 7));
      expect(result[3], DateTime(2025, 7, 2));
    });

    test('normalizes time to start of day', () {
      final start = DateTime(2025, 6, 18, 14, 30);
      final end = DateTime(2025, 6, 19, 20);
      final result = TimeSpanGenerator.generateDaysInRange(start, end);

      expect(result, hasLength(2));
      expect(result[0].hour, 0);
      expect(result[0].minute, 0);
    });
  });

  group('generateWeeksInRange', () {
    test('same week returns single Monday', () {
      final start = DateTime(2025, 6, 18);
      final end = DateTime(2025, 6, 20);
      final result = TimeSpanGenerator.generateWeeksInRange(start, end);

      expect(result, hasLength(1));
      expect(result.first, DateTime(2025, 6, 16));
    });

    test('3-week range returns 3 Mondays', () {
      final start = DateTime(2025, 6, 16);
      final end = DateTime(2025, 6, 30);
      final result = TimeSpanGenerator.generateWeeksInRange(start, end);

      expect(result, hasLength(3));
      expect(result[0], DateTime(2025, 6, 16));
      expect(result[1], DateTime(2025, 6, 23));
      expect(result[2], DateTime(2025, 6, 30));
    });

    test('mid-week dates normalize to Mondays', () {
      final start = DateTime(2025, 6, 18);
      final end = DateTime(2025, 6, 27);
      final result = TimeSpanGenerator.generateWeeksInRange(start, end);

      expect(result, hasLength(2));
      expect(result[0], DateTime(2025, 6, 16));
      expect(result[1], DateTime(2025, 6, 23));
    });
  });

  group('generateMonthsInRange', () {
    test('same month returns single first-of-month', () {
      final start = DateTime(2025, 6, 10);
      final end = DateTime(2025, 6, 25);
      final result = TimeSpanGenerator.generateMonthsInRange(start, end);

      expect(result, hasLength(1));
      expect(result.first, DateTime(2025, 6));
    });

    test('cross-year boundary', () {
      final start = DateTime(2025, 11, 15);
      final end = DateTime(2026, 2, 10);
      final result = TimeSpanGenerator.generateMonthsInRange(start, end);

      expect(result, hasLength(4));
      expect(result[0], DateTime(2025, 11));
      expect(result[1], DateTime(2025, 12));
      expect(result[2], DateTime(2026));
      expect(result[3], DateTime(2026, 2));
    });

    test('mid-month dates normalize to first of month', () {
      final start = DateTime(2025, 6, 18);
      final end = DateTime(2025, 8, 20);
      final result = TimeSpanGenerator.generateMonthsInRange(start, end);

      expect(result, hasLength(3));
      expect(result[0], DateTime(2025, 6));
      expect(result[1], DateTime(2025, 7));
      expect(result[2], DateTime(2025, 8));
    });
  });

  group('generateYearsInRange', () {
    test('same year returns single Jan 1', () {
      final start = DateTime(2025, 3, 15);
      final end = DateTime(2025, 10, 20);
      final result = TimeSpanGenerator.generateYearsInRange(start, end);

      expect(result, hasLength(1));
      expect(result.first, DateTime(2025));
    });

    test('multi-year range', () {
      final start = DateTime(2023, 6);
      final end = DateTime(2025, 6);
      final result = TimeSpanGenerator.generateYearsInRange(start, end);

      expect(result, hasLength(3));
      expect(result[0], DateTime(2023));
      expect(result[1], DateTime(2024));
      expect(result[2], DateTime(2025));
    });
  });
}
