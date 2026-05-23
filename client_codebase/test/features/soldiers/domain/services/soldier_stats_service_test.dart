import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

import '../../../../helpers/builders/soldier_builder.dart';

void main() {
  group('SoldierStatsService', () {
    group('getInitialStats', () {
      test('returns expected stat presets for each class', () {
        expect(
          SoldierStatsService.getInitialStats(SoldierClassType.knight).speed,
          4,
        );
        expect(
          SoldierStatsService.getInitialStats(SoldierClassType.mage).speed,
          5,
        );
        expect(
          SoldierStatsService.getInitialStats(SoldierClassType.healer).speed,
          4,
        );
        expect(
          SoldierStatsService.getInitialStats(SoldierClassType.bard).speed,
          6,
        );
      });
    });

    group('maxStatValue', () {
      test('is 99', () {
        expect(SoldierStatsService.maxStatValue, 99);
      });
    });

    group('getImageVariant', () {
      test('level 1 returns weak', () {
        expect(SoldierStatsService.getImageVariant(1), 'weak');
      });

      test('level 4 returns weak (upper boundary)', () {
        expect(SoldierStatsService.getImageVariant(4), 'weak');
      });

      test('level 5 returns medium (lower boundary)', () {
        expect(SoldierStatsService.getImageVariant(5), 'medium');
      });

      test('level 9 returns medium (upper boundary)', () {
        expect(SoldierStatsService.getImageVariant(9), 'medium');
      });

      test('level 10 returns strong (lower boundary)', () {
        expect(SoldierStatsService.getImageVariant(10), 'strong');
      });

      test('level 50 returns strong', () {
        expect(SoldierStatsService.getImageVariant(50), 'strong');
      });
    });

    group('hydrateSoldier', () {
      test('sets correct CombatSheet-derived HP for knight at level 1', () {
        final soldier = SoldierBuilder()
            .withSoldierClass(SoldierClassType.knight)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        final hydrated = SoldierStatsService.hydrateSoldier(
          soldier: soldier,
          level: 1,
          hpPercentage: 100,
        );

        expect(hydrated.level, 1);
        expect(hydrated.maxHp, 270);
        expect(hydrated.currentHp, 270);
        expect(
          hydrated.imagePath,
          'lib/app/assets/images/soldiers/knight/knight_soldier_weak.png',
        );
      });

      test(
        'sets correct CombatSheet-derived HP for mage at level 15 with 50% hp',
        () {
          final soldier = SoldierBuilder()
              .withSoldierClass(SoldierClassType.mage)
              .withArmor(1)
              .withStrength(2)
              .withIntelligence(6)
              .withSpeed(5)
              .withLuck(2)
              .withVitality(3)
              .build();

          final hydrated = SoldierStatsService.hydrateSoldier(
            soldier: soldier,
            level: 15,
            hpPercentage: 50,
          );

          expect(hydrated.level, 15);
          expect(hydrated.maxHp, 190);
          expect(hydrated.currentHp, 95);
          expect(
            hydrated.imagePath,
            'lib/app/assets/images/soldiers/mage/mage_soldier_strong.png',
          );
        },
      );

      test('preserves non-computed fields', () {
        final soldier = SoldierBuilder()
            .withId('my-soldier-id')
            .withName('Sir Lancelot')
            .withSoldierClass(SoldierClassType.knight)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        final hydrated = SoldierStatsService.hydrateSoldier(
          soldier: soldier,
          level: 5,
          hpPercentage: 80,
        );

        expect(hydrated.id, 'my-soldier-id');
        expect(hydrated.name, 'Sir Lancelot');
        expect(hydrated.soldierClass, SoldierClassType.knight);
        expect(hydrated.armor, 4);
      });
    });

    group('calculateTotalSkillPoints', () {
      test('level 1 returns 0', () {
        expect(SoldierStatsService.calculateTotalSkillPoints(1), 0);
      });

      test('level 10 returns 27', () {
        expect(SoldierStatsService.calculateTotalSkillPoints(10), 27);
      });
    });

    group('calculateSpentSkillPoints', () {
      test('knight with initial stats returns 0', () {
        final soldier = SoldierBuilder()
            .withSoldierClass(SoldierClassType.knight)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        expect(SoldierStatsService.calculateSpentSkillPoints(soldier), 0);
      });

      test('knight with increased stats returns correct spent points', () {
        final soldier = SoldierBuilder()
            .withSoldierClass(SoldierClassType.knight)
            .withArmor(6)
            .withStrength(5)
            .withIntelligence(3)
            .withSpeed(6)
            .withLuck(3)
            .withVitality(6)
            .build();

        expect(SoldierStatsService.calculateSpentSkillPoints(soldier), 12);
      });

      test('mage with partial stat increase returns correct spent points', () {
        final soldier = SoldierBuilder()
            .withSoldierClass(SoldierClassType.mage)
            .withArmor(1)
            .withStrength(2)
            .withIntelligence(8)
            .withSpeed(5)
            .withLuck(2)
            .withVitality(1)
            .build();

        expect(SoldierStatsService.calculateSpentSkillPoints(soldier), 2);
      });
    });

    group('calculateAvailableSkillPoints', () {
      test('level 1 knight with initial stats and no pending returns 0', () {
        final soldier = SoldierBuilder()
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(1)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        expect(
          SoldierStatsService.calculateAvailableSkillPoints(soldier, 0),
          0,
        );
      });

      test('level 10 knight with initial stats returns 27', () {
        final soldier = SoldierBuilder()
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(10)
            .withArmor(4)
            .withStrength(3)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        expect(
          SoldierStatsService.calculateAvailableSkillPoints(soldier, 0),
          27,
        );
      });

      test('level 10 knight with 6 spent and 3 pending returns 18', () {
        final soldier = SoldierBuilder()
            .withSoldierClass(SoldierClassType.knight)
            .withLevel(10)
            .withArmor(7)
            .withStrength(6)
            .withIntelligence(1)
            .withSpeed(4)
            .withLuck(1)
            .withVitality(4)
            .build();

        expect(
          SoldierStatsService.calculateAvailableSkillPoints(soldier, 3),
          18,
        );
      });
    });
  });
}
