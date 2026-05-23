import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';

class AllEquipmentSlotsChecker implements AchievementChecker {
  @override
  String get definitionId => DefaultDbData.achievementAllEquipmentSlotsId;

  @override
  AchievementTriggerType get triggerType =>
      AchievementTriggerType.equipmentDataChanged;

  @override
  bool evaluate(AchievementTrigger trigger) {
    if (trigger is! EquipmentDataChangedTrigger) {
      return false;
    }

    final filledSlots = trigger.equippedItems
        .where((item) => !item.isDeleted)
        .map((item) => item.slot)
        .toSet();

    return filledSlots.length == EquipmentSlot.values.length;
  }
}
