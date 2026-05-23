import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';

void main() {
  group('ExperienceService', () {
    group('calculateExperienceForHabitCompletion', () {
      test('returns 0 when alreadyGotExpToday is true', () {
        final result = ExperienceService.calculateExperienceForHabitCompletion(
          consecutiveDaysWithLogs: 5,
          grantBonus: true,
          alreadyGotExpToday: true,
        );

        expect(result, equals(0));
      });

      test('returns base XP +/- 5% when grantBonus is false', () {
        // pureExp = 45, variance: 45 * (-5..5) ~/ 100 = -2..2
        // range: 43..47
        for (var i = 0; i < 50; i++) {
          final result =
              ExperienceService.calculateExperienceForHabitCompletion(
                consecutiveDaysWithLogs: 10,
                grantBonus: false,
                alreadyGotExpToday: false,
              );

          expect(result, inInclusiveRange(43, 47));
        }
      });

      test(
        'returns base XP +/- 5% when grantBonus is true and consecutiveDays is 0',
        () {
          // pureExp = 45 + 0*15 = 45, range: 43..47
          for (var i = 0; i < 50; i++) {
            final result =
                ExperienceService.calculateExperienceForHabitCompletion(
                  consecutiveDaysWithLogs: 0,
                  grantBonus: true,
                  alreadyGotExpToday: false,
                );

            expect(result, inInclusiveRange(43, 47));
          }
        },
      );

      test(
        'returns 60 +/- 5% when grantBonus is true and consecutiveDays is 1',
        () {
          // pureExp = 45 + 1*15 = 60, variance: 60 * (-5..5) ~/ 100 = -3..3
          // range: 57..63
          for (var i = 0; i < 50; i++) {
            final result =
                ExperienceService.calculateExperienceForHabitCompletion(
                  consecutiveDaysWithLogs: 1,
                  grantBonus: true,
                  alreadyGotExpToday: false,
                );

            expect(result, inInclusiveRange(57, 63));
          }
        },
      );

      test(
        'returns 90 +/- 5% when grantBonus is true and consecutiveDays is 3',
        () {
          // pureExp = 45 + 3*15 = 90, variance: 90 * (-5..5) ~/ 100 = -4..4
          // range: 86..94
          for (var i = 0; i < 50; i++) {
            final result =
                ExperienceService.calculateExperienceForHabitCompletion(
                  consecutiveDaysWithLogs: 3,
                  grantBonus: true,
                  alreadyGotExpToday: false,
                );

            expect(result, inInclusiveRange(86, 94));
          }
        },
      );

      test(
        'returns flat 90 +/- 5% when grantBonus is true and consecutiveDays is 4',
        () {
          // pureExp = 90 (flat), variance: 90 * (-5..5) ~/ 100 = -4..4
          // range: 86..94
          for (var i = 0; i < 50; i++) {
            final result =
                ExperienceService.calculateExperienceForHabitCompletion(
                  consecutiveDaysWithLogs: 4,
                  grantBonus: true,
                  alreadyGotExpToday: false,
                );

            expect(result, inInclusiveRange(86, 94));
          }
        },
      );

      test(
        'returns flat 150 +/- 5% when grantBonus is true and consecutiveDays is 15',
        () {
          // pureExp = 150, variance: 150 * (-5..5) ~/ 100 = -7..7
          // range: 143..157
          for (var i = 0; i < 50; i++) {
            final result =
                ExperienceService.calculateExperienceForHabitCompletion(
                  consecutiveDaysWithLogs: 15,
                  grantBonus: true,
                  alreadyGotExpToday: false,
                );

            expect(result, inInclusiveRange(143, 157));
          }
        },
      );
    });

    group('calculateLevelFromExperience', () {
      test('returns level 1 for 0 XP', () {
        expect(ExperienceService.calculateLevelFromExperience(0), equals(1));
      });

      test('returns level 1 for negative XP', () {
        expect(ExperienceService.calculateLevelFromExperience(-10), equals(1));
      });

      test('returns level 2 for exactly 50 XP', () {
        expect(ExperienceService.calculateLevelFromExperience(50), equals(2));
      });

      test('returns level 3 for exactly 150 XP', () {
        expect(ExperienceService.calculateLevelFromExperience(150), equals(3));
      });

      test('returns level 10 for 2250 XP', () {
        expect(
          ExperienceService.calculateLevelFromExperience(2250),
          equals(10),
        );
      });

      test('returns correct high level for large XP', () {
        // Level 30 cumulative: 10500 (quadratic to 21) + 9 × 1000 (flat) = 19500
        expect(
          ExperienceService.calculateLevelFromExperience(19500),
          equals(30),
        );
      });
    });

    group('calculateExpForLevel', () {
      test('returns 0 for level 0', () {
        expect(ExperienceService.calculateExpForLevel(0), equals(0));
      });

      test('returns 0 for level 1', () {
        expect(ExperienceService.calculateExpForLevel(1), equals(0));
      });

      test('returns 50 for level 2', () {
        expect(ExperienceService.calculateExpForLevel(2), equals(50));
      });

      test('returns 150 for level 3', () {
        expect(ExperienceService.calculateExpForLevel(3), equals(150));
      });

      test('returns 2250 for level 10', () {
        // 50 * 9 * 10 / 2 = 2250
        expect(ExperienceService.calculateExpForLevel(10), equals(2250));
      });
    });

    group('xpThresholdForLevel', () {
      test('returns 50 for level 1', () {
        expect(ExperienceService.xpThresholdForLevel(1), equals(50));
      });

      test('returns 100 for level 2', () {
        expect(ExperienceService.xpThresholdForLevel(2), equals(100));
      });

      test('returns 500 for level 10', () {
        expect(ExperienceService.xpThresholdForLevel(10), equals(500));
      });
    });
  });
}
