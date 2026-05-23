import 'package:scope/features/battle/domain/services/real_life_stat_zone_service.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stat_type.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';

class StatZoneInfo {
  const StatZoneInfo({
    required this.statName,
    required this.statValue,
    required this.zoneName,
    required this.modifierPercent,
    this.combatEffect,
  });

  factory StatZoneInfo.fromStatValue({
    required String statName,
    required int statValue,
    String? combatEffect,
  }) {
    final modifier = RealLifeStatZoneService.zoneModifier(statValue);
    return StatZoneInfo(
      statName: statName,
      statValue: statValue,
      zoneName: RealLifeStatZoneService.zoneName(statValue),
      modifierPercent: (modifier * 100).round(),
      combatEffect: combatEffect,
    );
  }

  final String statName;
  final int statValue;
  final String zoneName;
  final int modifierPercent;
  final String? combatEffect;

  bool get hasCombatEffect => combatEffect != null;

  String get modifierDisplay {
    if (modifierPercent > 0) {
      return '+$modifierPercent%';
    }
    return '$modifierPercent%';
  }

  bool get isPositive => modifierPercent > 0;
  bool get isNegative => modifierPercent < 0;
  bool get isNeutral => modifierPercent == 0;

  static List<StatZoneInfo> fromRealLifeStats(RealLifeStats realLifeStats) {
    final statValues = {
      RealLifeStatType.strength: realLifeStats.strength,
      RealLifeStatType.intelligence: realLifeStats.intelligence,
      RealLifeStatType.vitality: realLifeStats.vitality,
      RealLifeStatType.clarity: realLifeStats.clarity,
      RealLifeStatType.social: realLifeStats.social,
      RealLifeStatType.charisma: realLifeStats.charisma,
      RealLifeStatType.willpower: realLifeStats.willpower,
    };

    return [
      for (final entry in statValues.entries)
        StatZoneInfo.fromStatValue(
          statName: entry.key.displayName,
          statValue: entry.value,
          combatEffect: entry.key.combatEffect,
        ),
    ];
  }
}
