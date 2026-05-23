import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/services/experience_service.dart';

void main() {
  group('ExperienceService', () {
    group('xpThresholdForLevel', () {
      test('scales linearly in quadratic region (levels 1-20)', () {
        expect(ExperienceService.xpThresholdForLevel(1), 50);
        expect(ExperienceService.xpThresholdForLevel(10), 500);
        expect(ExperienceService.xpThresholdForLevel(20), 1000);
      });

      test('caps at 1000 for levels above capLevel', () {
        expect(ExperienceService.xpThresholdForLevel(21), 1000);
        expect(ExperienceService.xpThresholdForLevel(50), 1000);
        expect(ExperienceService.xpThresholdForLevel(99), 1000);
      });
    });

    group('calculateExpForLevel', () {
      test('level 1 requires 0 XP', () {
        expect(ExperienceService.calculateExpForLevel(1), 0);
      });

      test('level 2 requires 50 XP', () {
        expect(ExperienceService.calculateExpForLevel(2), 50);
      });

      test('quadratic region matches old formula', () {
        expect(ExperienceService.calculateExpForLevel(5), 500);
        expect(ExperienceService.calculateExpForLevel(10), 2250);
        expect(ExperienceService.calculateExpForLevel(21), 10500);
      });

      test('flat region adds 1000 XP per level beyond cap', () {
        final level21Xp = ExperienceService.calculateExpForLevel(21);
        expect(ExperienceService.calculateExpForLevel(22), level21Xp + 1000);
        expect(ExperienceService.calculateExpForLevel(31), level21Xp + 10000);
      });

      test('level 100 is reachable', () {
        expect(ExperienceService.calculateExpForLevel(100), 89500);
      });
    });

    group('calculateLevelFromExperience', () {
      test('0 XP returns level 1', () {
        expect(ExperienceService.calculateLevelFromExperience(0), 1);
      });

      test('negative XP returns level 1', () {
        expect(ExperienceService.calculateLevelFromExperience(-100), 1);
      });

      test('exact level boundaries in quadratic region', () {
        expect(ExperienceService.calculateLevelFromExperience(50), 2);
        expect(ExperienceService.calculateLevelFromExperience(500), 5);
        expect(ExperienceService.calculateLevelFromExperience(2250), 10);
      });

      test('just below level boundary stays at previous level', () {
        expect(ExperienceService.calculateLevelFromExperience(49), 1);
        expect(ExperienceService.calculateLevelFromExperience(499), 4);
        expect(ExperienceService.calculateLevelFromExperience(2249), 9);
      });

      test('flat region levels correctly', () {
        expect(ExperienceService.calculateLevelFromExperience(10500), 21);
        expect(ExperienceService.calculateLevelFromExperience(10499), 20);

        expect(ExperienceService.calculateLevelFromExperience(11500), 22);
        expect(ExperienceService.calculateLevelFromExperience(11499), 21);
      });

      test('level 100 at expected XP', () {
        expect(ExperienceService.calculateLevelFromExperience(89500), 100);
        expect(ExperienceService.calculateLevelFromExperience(89499), 99);
      });

      test('round-trips with calculateExpForLevel for all levels 1-100', () {
        for (var level = 1; level <= 100; level++) {
          final xp = ExperienceService.calculateExpForLevel(level);
          expect(
            ExperienceService.calculateLevelFromExperience(xp),
            level,
            reason: 'Level $level should round-trip at $xp XP',
          );
        }
      });
    });

    group('getHabitSlotLimit', () {
      test('returns 8 for level 1', () {
        expect(ExperienceService.getHabitSlotLimit(1), equals(8));
      });

      test('returns 8 for level 2', () {
        expect(ExperienceService.getHabitSlotLimit(2), equals(8));
      });

      test('returns 9 for level 3', () {
        expect(ExperienceService.getHabitSlotLimit(3), equals(9));
      });

      test('returns 9 for level 4', () {
        expect(ExperienceService.getHabitSlotLimit(4), equals(9));
      });

      test('returns 10 for level 5', () {
        expect(ExperienceService.getHabitSlotLimit(5), equals(10));
      });

      test('returns 10 for level 6', () {
        expect(ExperienceService.getHabitSlotLimit(6), equals(10));
      });

      test('returns 12 for level 7', () {
        expect(ExperienceService.getHabitSlotLimit(7), equals(12));
      });

      test('returns 12 for level 9', () {
        expect(ExperienceService.getHabitSlotLimit(9), equals(12));
      });

      test('returns 14 for level 10', () {
        expect(ExperienceService.getHabitSlotLimit(10), equals(14));
      });

      test('returns 14 for level 11', () {
        expect(ExperienceService.getHabitSlotLimit(11), equals(14));
      });

      test('returns null (unlimited) for level 12', () {
        expect(ExperienceService.getHabitSlotLimit(12), isNull);
      });

      test('returns null (unlimited) for level 50', () {
        expect(ExperienceService.getHabitSlotLimit(50), isNull);
      });
    });

    group('getNextSlotUnlockLevel', () {
      test('returns 3 for level 1', () {
        expect(ExperienceService.getNextSlotUnlockLevel(1), equals(3));
      });

      test('returns 3 for level 2', () {
        expect(ExperienceService.getNextSlotUnlockLevel(2), equals(3));
      });

      test('returns 5 for level 3', () {
        expect(ExperienceService.getNextSlotUnlockLevel(3), equals(5));
      });

      test('returns 5 for level 4', () {
        expect(ExperienceService.getNextSlotUnlockLevel(4), equals(5));
      });

      test('returns 7 for level 5', () {
        expect(ExperienceService.getNextSlotUnlockLevel(5), equals(7));
      });

      test('returns 7 for level 6', () {
        expect(ExperienceService.getNextSlotUnlockLevel(6), equals(7));
      });

      test('returns 10 for level 7', () {
        expect(ExperienceService.getNextSlotUnlockLevel(7), equals(10));
      });

      test('returns 10 for level 9', () {
        expect(ExperienceService.getNextSlotUnlockLevel(9), equals(10));
      });

      test('returns 12 for level 10', () {
        expect(ExperienceService.getNextSlotUnlockLevel(10), equals(12));
      });

      test('returns 12 for level 11', () {
        expect(ExperienceService.getNextSlotUnlockLevel(11), equals(12));
      });

      test('returns current level when already unlimited', () {
        expect(ExperienceService.getNextSlotUnlockLevel(12), equals(12));
        expect(ExperienceService.getNextSlotUnlockLevel(50), equals(50));
      });
    });
  });
}
