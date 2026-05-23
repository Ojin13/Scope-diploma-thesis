import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

class RealLifeStatZoneService {
  static String zoneName(int statValue) {
    if (statValue <= 20) {
      return 'Danger Zone';
    }
    if (statValue <= 40) {
      return 'Slightly Neglected';
    }
    if (statValue <= 60) {
      return 'Baseline';
    }
    if (statValue <= 80) {
      return 'Doing Well';
    }
    return 'Mastery';
  }

  static double zoneModifier(int statValue) {
    if (statValue <= 20) {
      return -0.25;
    }
    if (statValue <= 40) {
      return -0.10;
    }
    if (statValue <= 60) {
      return 0;
    }
    if (statValue <= 80) {
      return 0.15;
    }
    return 0.25;
  }

  static CombatSheet applyZoneModifiers({
    required CombatSheet combatSheet,
    required RealLifeStats realLifeStats,
  }) {
    final strengthMod = zoneModifier(realLifeStats.strength);
    final intelligenceMod = zoneModifier(realLifeStats.intelligence);
    final vitalityMod = zoneModifier(realLifeStats.vitality);
    final clarityMod = zoneModifier(realLifeStats.clarity);

    return combatSheet.copyWith(
      attackPower: _applyModifier(combatSheet.attackPower, strengthMod),
      magicPower: _applyModifier(combatSheet.magicPower, intelligenceMod),
      maxHp: _applyModifier(combatSheet.maxHp, vitalityMod),
      magicDefenseRating: _applyModifier(
        combatSheet.magicDefenseRating,
        clarityMod,
      ),
    );
  }

  static int _applyModifier(int baseValue, double modifier) {
    return (baseValue * (1 + modifier)).round();
  }
}
