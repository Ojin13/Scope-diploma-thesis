import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/avatar_class_base_stats.dart';
import 'package:scope/features/battle/domain/models/unit_baseline.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

// Aggregates class base stats and equipped item bonuses into an UnitBaseline. Takes hydrated
// EquippedItems (containing full ItemInstance objects) and sums their totalStats maps with
// the class base stats.
@injectable
class EquipmentStatsAggregator {
  UnitBaseline aggregate({
    required AvatarClass avatarClass,
    required List<EquippedItem> equippedItems,
  }) {
    final classBase = AvatarClassBaseStats.forClass(avatarClass);

    var attackPower = classBase.attackPower;
    var magicPower = classBase.magicPower;
    var armorPoints = classBase.armorPoints;
    var magicDefensePoints = classBase.magicDefensePoints;
    var maxHp = classBase.maxHp;
    var speedPoints = classBase.speedPoints;
    var luckPoints = classBase.luckPoints;

    for (final item in equippedItems) {
      final stats = item.itemInstance.totalStats;
      attackPower += stats[GameStatKey.attackPower] ?? 0;
      magicPower += stats[GameStatKey.magicPower] ?? 0;
      armorPoints += stats[GameStatKey.armorPoints] ?? 0;
      magicDefensePoints += stats[GameStatKey.magicDefensePoints] ?? 0;
      maxHp += stats[GameStatKey.maxHp] ?? 0;
      speedPoints += stats[GameStatKey.speedPoints] ?? 0;
      luckPoints += stats[GameStatKey.luckPoints] ?? 0;
    }

    return UnitBaseline(
      attackPower: attackPower,
      magicPower: magicPower,
      armorPoints: armorPoints,
      magicDefensePoints: magicDefensePoints,
      maxHp: maxHp,
      speedPoints: speedPoints,
      luckPoints: luckPoints,
      baseDodgeChance: classBase.baseDodgeChance,
      basePhysicalDr: classBase.basePhysicalDr,
      baseParryChance: classBase.baseParryChance,
      baseMagicDr: classBase.baseMagicDr,
      armorPenetration: classBase.armorPenetration,
      critDamageMultiplier: classBase.critDamageMultiplier,
      magicDamageMultiplier: classBase.magicDamageMultiplier,
      strengthToMagicRatio: classBase.strengthToMagicRatio,
    );
  }
}
