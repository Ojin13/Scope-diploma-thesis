import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';

void main() {
  group('getStartOfWeek / getEndOfWeek', () {
    test('Monday returns itself as start of week', () {
      final monday = DateTime(2025, 3, 3);
      final start = monday.getStartOfWeek();
      expect(start, equals(DateTime(2025, 3, 3)));
    });

    test('Sunday returns previous Monday as start of week', () {
      final sunday = DateTime(2025, 3, 9);
      final start = sunday.getStartOfWeek();
      expect(start, equals(DateTime(2025, 3, 3)));
    });

    test('Wednesday returns previous Monday as start of week', () {
      final wednesday = DateTime(2025, 3, 5);
      final start = wednesday.getStartOfWeek();
      expect(start, equals(DateTime(2025, 3, 3)));
    });

    test('start of week crosses month boundary', () {
      final feb1 = DateTime(2025, 2);
      final start = feb1.getStartOfWeek();
      expect(start, equals(DateTime(2025, 1, 27)));
    });

    test('end of week crosses month boundary', () {
      final jan27 = DateTime(2025, 1, 27);
      final end = jan27.getEndOfWeek();
      expect(end, equals(DateTime(2025, 2, 2, 23, 59, 59, 999)));
    });

    test('start of week crosses year boundary', () {
      final jan1 = DateTime(2025);
      final start = jan1.getStartOfWeek();
      expect(start, equals(DateTime(2024, 12, 30)));
    });

    test('end of week crosses year boundary', () {
      final dec29 = DateTime(2025, 12, 29);
      final end = dec29.getEndOfWeek();
      expect(end, equals(DateTime(2026, 1, 4, 23, 59, 59, 999)));
    });
  });

  group('getIsoWeekYear', () {
    test('mid-year date returns calendar year', () {
      final june15 = DateTime(2025, 6, 15);
      expect(june15.getIsoWeekYear(), equals(2025));
    });

    test('Jan 1, 2025 (Wednesday) belongs to ISO year 2025', () {
      final jan1 = DateTime(2025);
      expect(jan1.getIsoWeekYear(), equals(2025));
    });

    test('Jan 1, 2023 (Sunday) belongs to ISO year 2022', () {
      final jan1 = DateTime(2023);
      expect(jan1.getIsoWeekYear(), equals(2022));
    });

    test('Jan 1, 2024 (Monday) belongs to ISO year 2024', () {
      final jan1 = DateTime(2024);
      expect(jan1.getIsoWeekYear(), equals(2024));
    });

    test('Dec 31, 2024 (Tuesday) belongs to ISO year 2025', () {
      final dec31 = DateTime(2024, 12, 31);
      expect(dec31.getIsoWeekYear(), equals(2025));
    });

    test('Dec 31, 2025 (Wednesday) belongs to ISO year 2026', () {
      final dec31 = DateTime(2025, 12, 31);
      expect(dec31.getIsoWeekYear(), equals(2026));
    });

    test('Dec 28, 2025 (Sunday) belongs to ISO year 2025', () {
      final dec28 = DateTime(2025, 12, 28);
      expect(dec28.getIsoWeekYear(), equals(2025));
    });

    test('Dec 31, 2015 (Thursday) belongs to ISO year 2015', () {
      final dec31 = DateTime(2015, 12, 31);
      expect(dec31.getIsoWeekYear(), equals(2015));
    });
  });

  group('getWeekNumber - ISO-8601', () {
    test('ISO-8601: 2025 week 1 contains Jan 4 (Saturday)', () {
      final jan1 = DateTime(2025);
      final jan4 = DateTime(2025, 1, 4);
      final jan5 = DateTime(2025, 1, 5);

      expect(jan1.getWeekNumber(), equals(1));
      expect(jan4.getWeekNumber(), equals(1));
      expect(jan5.getWeekNumber(), equals(1));
    });

    test('ISO-8601: 2025 week 2 starts on Jan 6 (Monday)', () {
      final jan6 = DateTime(2025, 1, 6);
      expect(jan6.getWeekNumber(), equals(2));
    });

    test('ISO-8601: 2024 week 1 - year starting on Monday', () {
      final jan1 = DateTime(2024);
      final jan4 = DateTime(2024, 1, 4);
      final jan7 = DateTime(2024, 1, 7);

      expect(jan1.getWeekNumber(), equals(1));
      expect(jan4.getWeekNumber(), equals(1));
      expect(jan7.getWeekNumber(), equals(1));
    });

    test('ISO-8601: 2023 Jan 1 (Sunday) belongs to week 52 of 2022', () {
      final jan1 = DateTime(2023);
      final jan2 = DateTime(2023, 1, 2);
      final jan4 = DateTime(2023, 1, 4);

      expect(jan1.getWeekNumber(), equals(52));
      expect(jan2.getWeekNumber(), equals(1));
      expect(jan4.getWeekNumber(), equals(1));
    });

    test('dates in the same week should have the same week number', () {
      final monday = DateTime(2025, 3, 3);
      final tuesday = DateTime(2025, 3, 4);
      final sunday = DateTime(2025, 3, 9);

      expect(monday.getWeekNumber(), equals(tuesday.getWeekNumber()));
      expect(monday.getWeekNumber(), equals(sunday.getWeekNumber()));
    });

    test('consecutive weeks should increment by 1', () {
      final week1 = DateTime(2025, 2, 3);
      final week2 = DateTime(2025, 2, 10);

      expect(week2.getWeekNumber(), equals(week1.getWeekNumber() + 1));
    });

    test('ISO-8601: leap year Feb 29, 2024', () {
      final feb29 = DateTime(2024, 2, 29);
      expect(feb29.getWeekNumber(), equals(9));
    });

    test('ISO-8601: year-end dates crossing into next year week 1', () {
      final dec31_2024 = DateTime(2024, 12, 31);
      expect(dec31_2024.getWeekNumber(), equals(1));

      final dec31_2025 = DateTime(2025, 12, 31);
      expect(dec31_2025.getWeekNumber(), equals(1));
    });

    test('ISO-8601: year with 53 weeks (2015)', () {
      final dec31_2015 = DateTime(2015, 12, 31);
      expect(dec31_2015.getWeekNumber(), equals(53));
      expect(dec31_2015.getIsoWeekYear(), equals(2015));

      final dec28_2015 = DateTime(2015, 12, 28);
      expect(dec28_2015.getWeekNumber(), equals(53));
    });

    test('ISO-8601: year with 53 weeks (2020, leap year)', () {
      final dec31_2020 = DateTime(2020, 12, 31);
      expect(dec31_2020.getWeekNumber(), equals(53));
      expect(dec31_2020.getIsoWeekYear(), equals(2020));
    });
  });

  group('isInSameWeekAs', () {
    test('same day returns true', () {
      final date = DateTime(2025, 3, 5);
      expect(date.isInSameWeekAs(DateTime(2025, 3, 5)), isTrue);
    });

    test('Monday and Sunday of same week returns true', () {
      final monday = DateTime(2025, 3, 3);
      final sunday = DateTime(2025, 3, 9);
      expect(monday.isInSameWeekAs(sunday), isTrue);
      expect(sunday.isInSameWeekAs(monday), isTrue);
    });

    test('Sunday and next Monday returns false', () {
      final sunday = DateTime(2025, 3, 9);
      final nextMonday = DateTime(2025, 3, 10);
      expect(sunday.isInSameWeekAs(nextMonday), isFalse);
    });

    test('cross-month same week returns true', () {
      final jan27 = DateTime(2025, 1, 27);
      final feb2 = DateTime(2025, 2, 2);
      expect(jan27.isInSameWeekAs(feb2), isTrue);
    });

    test('cross-year same week returns true', () {
      final dec29 = DateTime(2025, 12, 29);
      final jan4 = DateTime(2026, 1, 4);
      expect(dec29.isInSameWeekAs(jan4), isTrue);
    });
  });

  group('getReadableWeekRange', () {
    test('week within same month', () {
      final date = DateTime(2025, 3, 5);
      expect(date.getReadableWeekRange(), equals('3. March - 9. March 2025'));
    });

    test('week crossing month boundary', () {
      final date = DateTime(2025, 1, 29);
      expect(
        date.getReadableWeekRange(),
        equals('27. January - 2. February 2025'),
      );
    });

    test('week crossing year boundary', () {
      final date = DateTime(2025, 12, 31);
      expect(
        date.getReadableWeekRange(),
        equals('29. December - 4. January 2026'),
      );
    });
  });
}
