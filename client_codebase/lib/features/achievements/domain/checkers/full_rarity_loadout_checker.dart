import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';

class FullRarityLoadoutChecker implements AchievementChecker {
  FullRarityLoadoutChecker({
    required String definitionId,
    required this.requiredRarity,
  }) : _definitionId = definitionId;

  final String _definitionId;
  final ItemRarity requiredRarity;

  @override
  String get definitionId => _definitionId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.equipmentDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! EquipmentDataChangedTrigger) {
      return false;
    }

    final qualifyingSlots = trigger.equippedItems
        .where(
          (item) =>
              !item.isDeleted && item.itemInstance.rarity == requiredRarity,
        )
        .map((item) => item.slot)
        .toSet();

    return qualifyingSlots.length == EquipmentSlot.values.length;
  }
}
