import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/services/real_life_stats_calculation_service.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stat_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

import '../../../../helpers/builders/habit_completion_log_builder.dart';

void main() {
  group('RealLifeStatsCalculationService', () {
    group('calculateRealLifeStats', () {
      test(
        'returns all stats at 50 when no logs and registration is today',
        () {
          final today = DateTime(2025, 6, 15);

          final result = RealLifeStatsCalculationService.calculateRealLifeStats(
            registrationDate: today,
            currentDate: today,
            allCompletionLogs: [],
          );

          expect(
            result,
            RealLifeStats(
              strength: 50,
              intelligence: 50,
              social: 50,
              vitality: 50,
              clarity: 50,
              charisma: 50,
              willpower: 50,
            ),
          );
        },
      );

      test(
        'grants strength and applies penalty to other stats for one past day',
        () {
          final yesterday = DateTime(2025, 6, 14);
          final today = DateTime(2025, 6, 15);
          final log = HabitCompletionLogBuilder()
              .withLogTime(yesterday)
              .withGainedStrength(5)
              .build();

          final result = RealLifeStatsCalculationService.calculateRealLifeStats(
            registrationDate: yesterday,
            currentDate: today,
            allCompletionLogs: [log],
          );

          // strength: 50 + 5 = 55 (granted, no penalty)
          // others: 50 - 1 = 49 (not granted, penalty applied)
          expect(result.strength, 55);
          expect(result.intelligence, 49);
          expect(result.social, 49);
          expect(result.vitality, 49);
          expect(result.clarity, 49);
          expect(result.charisma, 49);
          expect(result.willpower, 49);
        },
      );

      test('does not apply penalty on the current day (today)', () {
        final today = DateTime(2025, 6, 15);

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: today,
          currentDate: today,
          allCompletionLogs: [],
        );

        expect(result.strength, 50);
        expect(result.intelligence, 50);
        expect(result.social, 50);
        expect(result.vitality, 50);
        expect(result.clarity, 50);
        expect(result.charisma, 50);
        expect(result.willpower, 50);
      });

      test(
        'bad habit negative value does not set granted and penalty still applies',
        () {
          final yesterday = DateTime(2025, 6, 14);
          final today = DateTime(2025, 6, 15);
          final log = HabitCompletionLogBuilder()
              .withLogTime(yesterday)
              .withGainedStrength(-3)
              .build();

          final result = RealLifeStatsCalculationService.calculateRealLifeStats(
            registrationDate: yesterday,
            currentDate: today,
            allCompletionLogs: [log],
          );

          // strength: max(0, 50 + (-3)) = 47, then penalty -1 = 46
          // others: 50 - 1 = 49
          expect(result.strength, 46);
          expect(result.intelligence, 49);
          expect(result.social, 49);
          expect(result.vitality, 49);
          expect(result.clarity, 49);
          expect(result.charisma, 49);
          expect(result.willpower, 49);
        },
      );

      test(
        'positive gain sets granted so no penalty even when net is negative',
        () {
          final yesterday = DateTime(2025, 6, 14);
          final today = DateTime(2025, 6, 15);
          final log1 = HabitCompletionLogBuilder()
              .withId('log-1')
              .withLogTime(yesterday)
              .withGainedStrength(5)
              .build();
          final log2 = HabitCompletionLogBuilder()
              .withId('log-2')
              .withLogTime(yesterday)
              .withGainedStrength(-3)
              .build();

          final result = RealLifeStatsCalculationService.calculateRealLifeStats(
            registrationDate: yesterday,
            currentDate: today,
            allCompletionLogs: [log1, log2],
          );

          // strength: 50 + 5 = 55 (granted), then max(0, 55-3) = 52, no penalty
          // others: 50 - 1 = 49
          expect(result.strength, 52);
          expect(result.intelligence, 49);
          expect(result.social, 49);
          expect(result.vitality, 49);
          expect(result.clarity, 49);
          expect(result.charisma, 49);
          expect(result.willpower, 49);
        },
      );

      test('stats are capped at minimum value of 0', () {
        // 51 days of penalty with no logs: 50 - 1*51 = -1 → capped at 0
        final registration = DateTime(2025, 5);
        final current = DateTime(2025, 6, 21);

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: registration,
          currentDate: current,
          allCompletionLogs: [],
        );

        // 51 past days (May 1 - June 20), today=June 21 (no penalty)
        // 50 - 1*51 = -1 → capped at 0
        expect(result.strength, 0);
        expect(result.intelligence, 0);
        expect(result.social, 0);
        expect(result.vitality, 0);
        expect(result.clarity, 0);
        expect(result.charisma, 0);
        expect(result.willpower, 0);
      });

      test('stats are capped at maximum value of 100', () {
        final yesterday = DateTime(2025, 6, 14);
        final today = DateTime(2025, 6, 15);
        // Grant a large positive value that exceeds 100
        final log = HabitCompletionLogBuilder()
            .withLogTime(yesterday)
            .withGainedStrength(80)
            .build();

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: yesterday,
          currentDate: today,
          allCompletionLogs: [log],
        );

        // strength: 50 + 80 = 130 → capped at 100
        expect(result.strength, 100);
        // others: 50 - 1 = 49
        expect(result.intelligence, 49);
      });

      test('multi-day penalty accumulation with no logs', () {
        // 3 past days, no logs
        final registration = DateTime(2025, 6, 12);
        final current = DateTime(2025, 6, 15);

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: registration,
          currentDate: current,
          allCompletionLogs: [],
        );

        // 3 past days (June 12, 13, 14), today=June 15 (no penalty)
        // 50 - 1*3 = 47
        expect(result.strength, 47);
        expect(result.intelligence, 47);
        expect(result.social, 47);
        expect(result.vitality, 47);
        expect(result.clarity, 47);
        expect(result.charisma, 47);
        expect(result.willpower, 47);
      });

      test('grants multiple stat types from a single log', () {
        final yesterday = DateTime(2025, 6, 14);
        final today = DateTime(2025, 6, 15);
        final log = HabitCompletionLogBuilder()
            .withLogTime(yesterday)
            .withGainedStrength(3)
            .withGainedIntelligence(4)
            .build();

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: yesterday,
          currentDate: today,
          allCompletionLogs: [log],
        );

        // strength: 50 + 3 = 53 (granted, no penalty)
        // intelligence: 50 + 4 = 54 (granted, no penalty)
        // social, vitality, clarity, charisma, willpower: 50 - 1 = 49
        expect(result.strength, 53);
        expect(result.intelligence, 54);
        expect(result.social, 49);
        expect(result.vitality, 49);
        expect(result.clarity, 49);
        expect(result.charisma, 49);
        expect(result.willpower, 49);
      });

      test('processes multiple logs on the same day summing gains', () {
        final yesterday = DateTime(2025, 6, 14);
        final today = DateTime(2025, 6, 15);
        final log1 = HabitCompletionLogBuilder()
            .withId('log-1')
            .withLogTime(yesterday)
            .withGainedStrength(3)
            .build();
        final log2 = HabitCompletionLogBuilder()
            .withId('log-2')
            .withLogTime(yesterday)
            .withGainedStrength(4)
            .build();

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: yesterday,
          currentDate: today,
          allCompletionLogs: [log1, log2],
        );

        // strength: 50 + 3 + 4 = 57 (granted by first log, no penalty)
        // others: 50 - 1 = 49
        expect(result.strength, 57);
        expect(result.intelligence, 49);
      });

      test('processes logs across multiple days correctly', () {
        final day1 = DateTime(2025, 6, 13);
        final day2 = DateTime(2025, 6, 14);
        final today = DateTime(2025, 6, 15);
        final log1 = HabitCompletionLogBuilder()
            .withId('log-1')
            .withLogTime(day1)
            .withGainedStrength(5)
            .build();
        final log2 = HabitCompletionLogBuilder()
            .withId('log-2')
            .withLogTime(day2)
            .withGainedStrength(3)
            .build();

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: day1,
          currentDate: today,
          allCompletionLogs: [log1, log2],
        );

        // Day1: strength=50+5=55 (granted), others=50-1=49
        // Day2: strength=55+3=58 (granted), others=49-1=48
        // Today: no penalty
        expect(result.strength, 58);
        expect(result.intelligence, 48);
        expect(result.social, 48);
        expect(result.vitality, 48);
        expect(result.clarity, 48);
        expect(result.charisma, 48);
        expect(result.willpower, 48);
      });

      test('all seven stats can be granted independently on the same day', () {
        final yesterday = DateTime(2025, 6, 14);
        final today = DateTime(2025, 6, 15);
        final log = HabitCompletionLogBuilder()
            .withLogTime(yesterday)
            .withGainedStrength(2)
            .withGainedIntelligence(3)
            .withGainedSocial(4)
            .withGainedVitality(5)
            .withGainedClarity(6)
            .withGainedCharisma(7)
            .withGainedWillpower(8)
            .build();

        final result = RealLifeStatsCalculationService.calculateRealLifeStats(
          registrationDate: yesterday,
          currentDate: today,
          allCompletionLogs: [log],
        );

        // All granted, no penalties
        expect(result.strength, 52);
        expect(result.intelligence, 53);
        expect(result.social, 54);
        expect(result.vitality, 55);
        expect(result.clarity, 56);
        expect(result.charisma, 57);
        expect(result.willpower, 58);
      });
    });

    group('calculateDailyNetChanges', () {
      test('returns all zeros when there are no logs', () {
        final targetDate = DateTime(2025, 6, 15);

        final result = RealLifeStatsCalculationService.calculateDailyNetChanges(
          targetDate: targetDate,
          allCompletionLogs: [],
        );

        expect(result[RealLifeStatType.strength], 0);
        expect(result[RealLifeStatType.intelligence], 0);
        expect(result[RealLifeStatType.social], 0);
        expect(result[RealLifeStatType.vitality], 0);
        expect(result[RealLifeStatType.clarity], 0);
        expect(result[RealLifeStatType.charisma], 0);
        expect(result[RealLifeStatType.willpower], 0);
      });

      test('sums a single log with gained strength', () {
        final targetDate = DateTime(2025, 6, 15);
        final log = HabitCompletionLogBuilder()
            .withLogTime(DateTime(2025, 6, 15, 10, 30))
            .withGainedStrength(5)
            .build();

        final result = RealLifeStatsCalculationService.calculateDailyNetChanges(
          targetDate: targetDate,
          allCompletionLogs: [log],
        );

        expect(result[RealLifeStatType.strength], 5);
        expect(result[RealLifeStatType.intelligence], 0);
        expect(result[RealLifeStatType.social], 0);
        expect(result[RealLifeStatType.vitality], 0);
        expect(result[RealLifeStatType.clarity], 0);
        expect(result[RealLifeStatType.charisma], 0);
        expect(result[RealLifeStatType.willpower], 0);
      });

      test('sums multiple logs for the same stat', () {
        final targetDate = DateTime(2025, 6, 15);
        final log1 = HabitCompletionLogBuilder()
            .withId('log-1')
            .withLogTime(DateTime(2025, 6, 15, 9))
            .withGainedStrength(3)
            .build();
        final log2 = HabitCompletionLogBuilder()
            .withId('log-2')
            .withLogTime(DateTime(2025, 6, 15, 14))
            .withGainedStrength(7)
            .build();

        final result = RealLifeStatsCalculationService.calculateDailyNetChanges(
          targetDate: targetDate,
          allCompletionLogs: [log1, log2],
        );

        expect(result[RealLifeStatType.strength], 10);
      });

      test('skips deleted logs', () {
        final targetDate = DateTime(2025, 6, 15);
        final log = HabitCompletionLogBuilder()
            .withLogTime(DateTime(2025, 6, 15, 10))
            .withGainedStrength(5)
            .deleted()
            .build();

        final result = RealLifeStatsCalculationService.calculateDailyNetChanges(
          targetDate: targetDate,
          allCompletionLogs: [log],
        );

        expect(result[RealLifeStatType.strength], 0);
      });

      test('skips logs from a different day', () {
        final targetDate = DateTime(2025, 6, 15);
        final log = HabitCompletionLogBuilder()
            .withLogTime(DateTime(2025, 6, 14, 10))
            .withGainedStrength(5)
            .build();

        final result = RealLifeStatsCalculationService.calculateDailyNetChanges(
          targetDate: targetDate,
          allCompletionLogs: [log],
        );

        expect(result[RealLifeStatType.strength], 0);
      });
    });

    group('calculateCappedGain', () {
      test('returns negative gain as-is without capping', () {
        final result = RealLifeStatsCalculationService.calculateCappedGain(
          requestedGain: -5,
          currentNetChange: 3,
        );

        expect(result, -5);
      });

      test('returns 0 when currentNetChange is already at the daily cap', () {
        final result = RealLifeStatsCalculationService.calculateCappedGain(
          requestedGain: 5,
          currentNetChange: 10,
        );

        expect(result, 0);
      });

      test(
        'returns remaining cap when requested gain exceeds remaining capacity',
        () {
          final result = RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: 5,
            currentNetChange: 7,
          );

          // remaining = 10 - 7 = 3, min(5, 3) = 3
          expect(result, 3);
        },
      );

      test('returns full requested gain when within remaining capacity', () {
        final result = RealLifeStatsCalculationService.calculateCappedGain(
          requestedGain: 5,
          currentNetChange: 2,
        );

        // remaining = 10 - 2 = 8, min(5, 8) = 5
        expect(result, 5);
      });

      test(
        'returns exact cap when requested gain equals remaining capacity',
        () {
          final result = RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: 10,
            currentNetChange: 0,
          );

          // remaining = 10 - 0 = 10, min(10, 10) = 10
          expect(result, 10);
        },
      );
    });
  });
}
