import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/services/real_life_stat_zone_service.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

void main() {
  group('zoneModifier', () {
    test('returns -25% for Danger Zone (0-20)', () {
      expect(RealLifeStatZoneService.zoneModifier(0), -0.25);
      expect(RealLifeStatZoneService.zoneModifier(10), -0.25);
      expect(RealLifeStatZoneService.zoneModifier(20), -0.25);
    });

    test('returns -10% for Slightly Neglected (21-40)', () {
      expect(RealLifeStatZoneService.zoneModifier(21), -0.10);
      expect(RealLifeStatZoneService.zoneModifier(30), -0.10);
      expect(RealLifeStatZoneService.zoneModifier(40), -0.10);
    });

    test('returns 0% for Baseline (41-60)', () {
      expect(RealLifeStatZoneService.zoneModifier(41), 0);
      expect(RealLifeStatZoneService.zoneModifier(50), 0);
      expect(RealLifeStatZoneService.zoneModifier(60), 0);
    });

    test('returns +15% for Doing Well (61-80)', () {
      expect(RealLifeStatZoneService.zoneModifier(61), 0.15);
      expect(RealLifeStatZoneService.zoneModifier(70), 0.15);
      expect(RealLifeStatZoneService.zoneModifier(80), 0.15);
    });

    test('returns +25% for Mastery (81-100)', () {
      expect(RealLifeStatZoneService.zoneModifier(81), 0.25);
      expect(RealLifeStatZoneService.zoneModifier(90), 0.25);
      expect(RealLifeStatZoneService.zoneModifier(100), 0.25);
    });

    test('zone boundaries are correct', () {
      // Boundary between Danger Zone and Slightly Neglected
      expect(RealLifeStatZoneService.zoneModifier(20), -0.25);
      expect(RealLifeStatZoneService.zoneModifier(21), -0.10);

      // Boundary between Slightly Neglected and Baseline
      expect(RealLifeStatZoneService.zoneModifier(40), -0.10);
      expect(RealLifeStatZoneService.zoneModifier(41), 0);

      // Boundary between Baseline and Doing Well
      expect(RealLifeStatZoneService.zoneModifier(60), 0);
      expect(RealLifeStatZoneService.zoneModifier(61), 0.15);

      // Boundary between Doing Well and Mastery
      expect(RealLifeStatZoneService.zoneModifier(80), 0.15);
      expect(RealLifeStatZoneService.zoneModifier(81), 0.25);
    });
  });

  group('applyZoneModifiers', () {
    const baseCombatSheet = CombatSheet(
      attackPower: 100,
      magicPower: 80,
      armorRating: 60,
      magicDefenseRating: 40,
      maxHp: 200,
      speedRating: 150,
      critChance: 0.25,
      dodgeChance: 0.10,
    );

    test('baseline stats (41-60) leave combat sheet unchanged', () {
      final result = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: baseCombatSheet,
        realLifeStats: RealLifeStats(
          strength: 50,
          intelligence: 50,
          social: 50,
          vitality: 50,
          clarity: 50,
          charisma: 50,
          willpower: 50,
        ),
      );

      expect(result.attackPower, 100);
      expect(result.magicPower, 80);
      expect(result.maxHp, 200);
      expect(result.magicDefenseRating, 40);
      expect(result.speedRating, 150);
      expect(result.critChance, 0.25);
      expect(result.dodgeChance, 0.10);
    });

    test('mastery zone boosts all affected stats by +25%', () {
      final result = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: baseCombatSheet,
        realLifeStats: RealLifeStats(
          strength: 90,
          intelligence: 90,
          social: 90,
          vitality: 90,
          clarity: 90,
          charisma: 90,
          willpower: 90,
        ),
      );

      expect(result.attackPower, 125); // 100 * 1.25
      expect(result.magicPower, 100); // 80 * 1.25
      expect(result.maxHp, 250); // 200 * 1.25
      expect(result.magicDefenseRating, 50); // 40 * 1.25
    });

    test('danger zone reduces all affected stats by -25%', () {
      final result = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: baseCombatSheet,
        realLifeStats: RealLifeStats(
          strength: 10,
          intelligence: 10,
          social: 10,
          vitality: 10,
          clarity: 10,
          charisma: 10,
          willpower: 10,
        ),
      );

      expect(result.attackPower, 75); // 100 * 0.75
      expect(result.magicPower, 60); // 80 * 0.75
      expect(result.maxHp, 150); // 200 * 0.75
      expect(result.magicDefenseRating, 30); // 40 * 0.75
    });

    test('maps correct real-life stats to combat stats', () {
      final result = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: baseCombatSheet,
        realLifeStats: RealLifeStats(
          strength: 90,
          intelligence: 50,
          social: 50,
          vitality: 50,
          clarity: 50,
          charisma: 50,
          willpower: 50,
        ),
      );

      expect(result.attackPower, 125);
      expect(result.magicPower, 80);
      expect(result.maxHp, 200);
      expect(result.magicDefenseRating, 40);
    });

    test('social stat has no combat effect', () {
      final withHighSocial = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: baseCombatSheet,
        realLifeStats: RealLifeStats(
          strength: 50,
          intelligence: 50,
          social: 100,
          vitality: 50,
          clarity: 50,
          charisma: 50,
          willpower: 50,
        ),
      );
      final withLowSocial = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: baseCombatSheet,
        realLifeStats: RealLifeStats(
          strength: 50,
          intelligence: 50,
          social: 0,
          vitality: 50,
          clarity: 50,
          charisma: 50,
          willpower: 50,
        ),
      );

      expect(withHighSocial.attackPower, withLowSocial.attackPower);
      expect(withHighSocial.magicPower, withLowSocial.magicPower);
      expect(withHighSocial.maxHp, withLowSocial.maxHp);
      expect(
        withHighSocial.magicDefenseRating,
        withLowSocial.magicDefenseRating,
      );
    });

    test('does not modify speed, crit, or dodge', () {
      final result = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: baseCombatSheet,
        realLifeStats: RealLifeStats(
          strength: 90,
          intelligence: 90,
          social: 90,
          vitality: 90,
          clarity: 90,
          charisma: 90,
          willpower: 90,
        ),
      );

      expect(result.speedRating, baseCombatSheet.speedRating);
      expect(result.critChance, baseCombatSheet.critChance);
      expect(result.dodgeChance, baseCombatSheet.dodgeChance);
    });
  });
}
