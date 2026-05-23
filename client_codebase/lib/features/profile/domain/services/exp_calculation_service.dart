import 'dart:math';

import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class ExpCalculationService {
  static const int habitLogExp = 25;
  static const int maxDailyHabitCompletionsForExp = 20;
  static const int maxDailyJournalEntriesForExp = 10;
  static const int journalBaseExp = 20;
  static const int infocardCompletionExp = 20;
  static const int journalMaxLengthBonus = 30;
  static const int journalCharsPerBonusPoint = 100;

  static ({int exp, int gold}) goalCompletionReward(
    TimePeriodType periodType,
  ) {
    return switch (periodType) {
      TimePeriodType.day => (exp: 25, gold: 25),
      TimePeriodType.week => (exp: 50, gold: 50),
      TimePeriodType.month => (exp: 100, gold: 100),
      TimePeriodType.year => (exp: 500, gold: 500),
    };
  }

  static int calculateJournalEntryExp(int contentLength) {
    final lengthBonus = min(
      contentLength ~/ journalCharsPerBonusPoint,
      journalMaxLengthBonus,
    );
    return journalBaseExp + lengthBonus;
  }
}
