import 'dart:math';

import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stat_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

class RealLifeStatsCalculationService {
  static const int initialStatValue = 50;
  static const int dailyPenalty = 1;
  static const int minStatValue = 0;
  static const int maxStatValue = 100;
  static const int maxDailyStatGain = 10;

  // convenience for callers that don't already have completion logs loaded
  static Future<RealLifeStats?> computeFromRepositories({
    required DateTime registrationDate,
    required HabitRepository habitRepository,
    JournalEntryRepository? journalEntryRepository,
  }) async {
    try {
      final habitsStream = habitRepository.getHydratedStream().getValue();
      if (habitsStream == null) {
        return null;
      }
      final habits = await habitsStream.first;

      final allCompletionLogs = <HabitCompletionLog>[];
      for (final habit in habits) {
        allCompletionLogs.addAll(habit.completionLogs);
      }

      var journalEntries = const <JournalEntry>[];
      if (journalEntryRepository != null) {
        final journalStream = journalEntryRepository
            .getHydratedStream()
            .getValue();
        if (journalStream != null) {
          journalEntries = await journalStream.first;
        }
      }

      return calculateRealLifeStats(
        registrationDate: registrationDate,
        currentDate: MockableDate.localNow(),
        allCompletionLogs: allCompletionLogs,
        allJournalEntries: journalEntries,
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logWarning(
        'Failed to compute real-life stats from repositories: $e',
        stackTrace,
      );
      return null;
    }
  }

  // stats start at 50 on registration day, penalty is 1 per past day without
  // a positive grant for that stat, final values are clamped to 0..100
  // gained values are consumed as stored, cap is applied at write-time
  static RealLifeStats calculateRealLifeStats({
    required DateTime registrationDate,
    required DateTime currentDate,
    required List<HabitCompletionLog> allCompletionLogs,
    List<JournalEntry> allJournalEntries = const [],
  }) {
    var strength = initialStatValue;
    var intelligence = initialStatValue;
    var social = initialStatValue;
    var vitality = initialStatValue;
    var clarity = initialStatValue;
    var charisma = initialStatValue;
    var willpower = initialStatValue;

    final logsByDay = <DateTime, List<HabitCompletionLog>>{};
    for (final log in allCompletionLogs) {
      final day = log.logTime.getStartOfDay();
      logsByDay.putIfAbsent(day, () => []).add(log);
    }

    final journalEntriesByDay = <DateTime, List<JournalEntry>>{};
    for (final journalEntry in allJournalEntries) {
      if (journalEntry.isDeleted) continue;

      final day = journalEntry.timePeriod.timeValue.getStartOfDay();
      journalEntriesByDay.putIfAbsent(day, () => []).add(journalEntry);
    }

    final registrationDay = registrationDate.getStartOfDay();
    final today = currentDate.getStartOfDay();

    // nextDay keeps the iteration on local midnight, Duration(days: 1) drifts
    // across DST transitions and breaks the day keyed lookups below
    for (
      var day = registrationDay;
      day.isBeforeOrSame(today);
      day = day.nextDay()
    ) {
      final dayLogs = logsByDay[day] ?? [];
      final dayJournalEntries = journalEntriesByDay[day] ?? [];
      final isToday = day.isSameDay(today);

      // a positive gain from either source marks the stat as granted and
      // skips the daily penalty for that stat
      var strengthGranted = false;
      var intelligenceGranted = false;
      var socialGranted = false;
      var vitalityGranted = false;
      var clarityGranted = false;
      var charismaGranted = false;
      var willpowerGranted = false;

      for (final log in dayLogs) {
        final gainedStrength = log.gainedStrength;
        if (gainedStrength != null) {
          if (gainedStrength > 0) {
            strengthGranted = true;
            strength += gainedStrength;
          } else if (gainedStrength < 0) {
            strength = max(minStatValue, strength + gainedStrength);
          }
        }

        final gainedIntelligence = log.gainedIntelligence;
        if (gainedIntelligence != null) {
          if (gainedIntelligence > 0) {
            intelligenceGranted = true;
            intelligence += gainedIntelligence;
          } else if (gainedIntelligence < 0) {
            intelligence = max(minStatValue, intelligence + gainedIntelligence);
          }
        }

        final gainedSocial = log.gainedSocial;
        if (gainedSocial != null) {
          if (gainedSocial > 0) {
            socialGranted = true;
            social += gainedSocial;
          } else if (gainedSocial < 0) {
            social = max(minStatValue, social + gainedSocial);
          }
        }

        final gainedVitality = log.gainedVitality;
        if (gainedVitality != null) {
          if (gainedVitality > 0) {
            vitalityGranted = true;
            vitality += gainedVitality;
          } else if (gainedVitality < 0) {
            vitality = max(minStatValue, vitality + gainedVitality);
          }
        }

        final gainedClarity = log.gainedClarity;
        if (gainedClarity != null) {
          if (gainedClarity > 0) {
            clarityGranted = true;
            clarity += gainedClarity;
          } else if (gainedClarity < 0) {
            clarity = max(minStatValue, clarity + gainedClarity);
          }
        }

        final gainedCharisma = log.gainedCharisma;
        if (gainedCharisma != null) {
          if (gainedCharisma > 0) {
            charismaGranted = true;
            charisma += gainedCharisma;
          } else if (gainedCharisma < 0) {
            charisma = max(minStatValue, charisma + gainedCharisma);
          }
        }

        final gainedWillpower = log.gainedWillpower;
        if (gainedWillpower != null) {
          if (gainedWillpower > 0) {
            willpowerGranted = true;
            willpower += gainedWillpower;
          } else if (gainedWillpower < 0) {
            willpower = max(minStatValue, willpower + gainedWillpower);
          }
        }
      }

      for (final journalEntry in dayJournalEntries) {
        final gainedStrength = journalEntry.gainedStrength;
        if (gainedStrength != null) {
          if (gainedStrength > 0) {
            strengthGranted = true;
            strength += gainedStrength;
          } else if (gainedStrength < 0) {
            strength = max(minStatValue, strength + gainedStrength);
          }
        }

        final gainedIntelligence = journalEntry.gainedIntelligence;
        if (gainedIntelligence != null) {
          if (gainedIntelligence > 0) {
            intelligenceGranted = true;
            intelligence += gainedIntelligence;
          } else if (gainedIntelligence < 0) {
            intelligence = max(minStatValue, intelligence + gainedIntelligence);
          }
        }

        final gainedSocial = journalEntry.gainedSocial;
        if (gainedSocial != null) {
          if (gainedSocial > 0) {
            socialGranted = true;
            social += gainedSocial;
          } else if (gainedSocial < 0) {
            social = max(minStatValue, social + gainedSocial);
          }
        }

        final gainedVitality = journalEntry.gainedVitality;
        if (gainedVitality != null) {
          if (gainedVitality > 0) {
            vitalityGranted = true;
            vitality += gainedVitality;
          } else if (gainedVitality < 0) {
            vitality = max(minStatValue, vitality + gainedVitality);
          }
        }

        final gainedClarity = journalEntry.gainedClarity;
        if (gainedClarity != null) {
          if (gainedClarity > 0) {
            clarityGranted = true;
            clarity += gainedClarity;
          } else if (gainedClarity < 0) {
            clarity = max(minStatValue, clarity + gainedClarity);
          }
        }

        final gainedCharisma = journalEntry.gainedCharisma;
        if (gainedCharisma != null) {
          if (gainedCharisma > 0) {
            charismaGranted = true;
            charisma += gainedCharisma;
          } else if (gainedCharisma < 0) {
            charisma = max(minStatValue, charisma + gainedCharisma);
          }
        }

        final gainedWillpower = journalEntry.gainedWillpower;
        if (gainedWillpower != null) {
          if (gainedWillpower > 0) {
            willpowerGranted = true;
            willpower += gainedWillpower;
          } else if (gainedWillpower < 0) {
            willpower = max(minStatValue, willpower + gainedWillpower);
          }
        }
      }

      // penalty applies only to past days
      if (!isToday) {
        if (!strengthGranted) {
          strength = max(minStatValue, strength - dailyPenalty);
        }
        if (!intelligenceGranted) {
          intelligence = max(minStatValue, intelligence - dailyPenalty);
        }
        if (!socialGranted) {
          social = max(minStatValue, social - dailyPenalty);
        }
        if (!vitalityGranted) {
          vitality = max(minStatValue, vitality - dailyPenalty);
        }
        if (!clarityGranted) {
          clarity = max(minStatValue, clarity - dailyPenalty);
        }
        if (!charismaGranted) {
          charisma = max(minStatValue, charisma - dailyPenalty);
        }
        if (!willpowerGranted) {
          willpower = max(minStatValue, willpower - dailyPenalty);
        }
      }
    }

    strength = min(maxStatValue, max(minStatValue, strength));
    intelligence = min(maxStatValue, max(minStatValue, intelligence));
    social = min(maxStatValue, max(minStatValue, social));
    vitality = min(maxStatValue, max(minStatValue, vitality));
    clarity = min(maxStatValue, max(minStatValue, clarity));
    charisma = min(maxStatValue, max(minStatValue, charisma));
    willpower = min(maxStatValue, max(minStatValue, willpower));

    return RealLifeStats(
      strength: strength,
      intelligence: intelligence,
      social: social,
      vitality: vitality,
      clarity: clarity,
      charisma: charisma,
      willpower: willpower,
    );
  }

  // net positive plus negative changes on a single day
  static Map<RealLifeStatType, int> calculateDailyNetChanges({
    required DateTime targetDate,
    required List<HabitCompletionLog> allCompletionLogs,
    List<JournalEntry> allJournalEntries = const [],
  }) {
    final targetDay = targetDate.getStartOfDay();

    var strengthChange = 0;
    var intelligenceChange = 0;
    var socialChange = 0;
    var vitalityChange = 0;
    var clarityChange = 0;
    var charismaChange = 0;
    var willpowerChange = 0;

    for (final log in allCompletionLogs) {
      if (log.isDeleted) continue;

      if (!log.logTime.getStartOfDay().isSameDay(targetDay)) continue;

      if (log.gainedStrength != null) {
        strengthChange += log.gainedStrength!;
      }
      if (log.gainedIntelligence != null) {
        intelligenceChange += log.gainedIntelligence!;
      }
      if (log.gainedSocial != null) {
        socialChange += log.gainedSocial!;
      }
      if (log.gainedVitality != null) {
        vitalityChange += log.gainedVitality!;
      }
      if (log.gainedClarity != null) {
        clarityChange += log.gainedClarity!;
      }
      if (log.gainedCharisma != null) {
        charismaChange += log.gainedCharisma!;
      }
      if (log.gainedWillpower != null) {
        willpowerChange += log.gainedWillpower!;
      }
    }

    for (final journalEntry in allJournalEntries) {
      if (journalEntry.isDeleted) continue;

      final journalDay = journalEntry.timePeriod.timeValue.getStartOfDay();
      if (!journalDay.isSameDay(targetDay)) continue;

      if (journalEntry.gainedStrength != null) {
        strengthChange += journalEntry.gainedStrength!;
      }
      if (journalEntry.gainedIntelligence != null) {
        intelligenceChange += journalEntry.gainedIntelligence!;
      }
      if (journalEntry.gainedSocial != null) {
        socialChange += journalEntry.gainedSocial!;
      }
      if (journalEntry.gainedVitality != null) {
        vitalityChange += journalEntry.gainedVitality!;
      }
      if (journalEntry.gainedClarity != null) {
        clarityChange += journalEntry.gainedClarity!;
      }
      if (journalEntry.gainedCharisma != null) {
        charismaChange += journalEntry.gainedCharisma!;
      }
      if (journalEntry.gainedWillpower != null) {
        willpowerChange += journalEntry.gainedWillpower!;
      }
    }

    return {
      RealLifeStatType.strength: strengthChange,
      RealLifeStatType.intelligence: intelligenceChange,
      RealLifeStatType.social: socialChange,
      RealLifeStatType.vitality: vitalityChange,
      RealLifeStatType.clarity: clarityChange,
      RealLifeStatType.charisma: charismaChange,
      RealLifeStatType.willpower: willpowerChange,
    };
  }

  // positive gains are capped so the daily net change stays within maxDailyStatGain
  // negative gains from bad habits are always applied in full
  static int calculateCappedGain({
    required int requestedGain,
    required int currentNetChange,
  }) {
    if (requestedGain <= 0) {
      return requestedGain;
    }

    if (currentNetChange >= maxDailyStatGain) {
      return 0;
    }

    final remainingCap = maxDailyStatGain - currentNetChange;
    return min(requestedGain, remainingCap);
  }
}
