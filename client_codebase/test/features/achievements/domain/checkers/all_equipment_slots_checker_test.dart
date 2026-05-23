import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/checkers/all_equipment_slots_checker.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';

void main() {
  late AllEquipmentSlotsChecker checker;

  setUp(() {
    checker = AllEquipmentSlotsChecker();
  });

  test('definitionId matches DefaultDbData constant', () {
    expect(
      checker.definitionId,
      DefaultDbData.achievementAllEquipmentSlotsId,
    );
  });

  test('triggerType is equipmentDataChanged', () {
    expect(checker.triggerType, AchievementTriggerType.equipmentDataChanged);
  });

  group('evaluate', () {
    EquippedItem equippedItem(EquipmentSlot slot, {bool isDeleted = false}) {
      return EquippedItem(
        id: 'equipped-${slot.name}',
        slot: slot,
        itemInstance: ItemInstance(
          id: 'item-${slot.name}',
          name: 'Test ${slot.name}',
          description: 'A test item.',
          imagePath: 'assets/items/test.png',
          itemType: slot.toItemType,
          baseStats: const {},
          bonusStats: const {},
          buyPrice: 10,
          itemLevel: 1,
          rarity: ItemRarity.common,
          isDeleted: false,
        ),
        isDeleted: isDeleted,
      );
    }

    List<EquippedItem> allSlotsFilled() {
      return EquipmentSlot.values.map(equippedItem).toList();
    }

    test('returns true when all 8 slots are filled', () {
      final trigger = AchievementTrigger.equipmentDataChanged(
        allSlotsFilled(),
      );

      expect(checker.evaluate(trigger), isTrue);
    });

    test('returns false when one slot is missing', () {
      final items = allSlotsFilled()
        ..removeWhere((item) => item.slot == EquipmentSlot.belt);

      final trigger = AchievementTrigger.equipmentDataChanged(items);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false when a slot item is deleted', () {
      final items = EquipmentSlot.values
          .map(
            (slot) => equippedItem(
              slot,
              isDeleted: slot == EquipmentSlot.ring,
            ),
          )
          .toList();

      final trigger = AchievementTrigger.equipmentDataChanged(items);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false with empty equipment list', () {
      const trigger = AchievementTrigger.equipmentDataChanged([]);

      expect(checker.evaluate(trigger), isFalse);
    });

    test('returns false with wrong trigger type', () {
      const trigger = AchievementTrigger.soldierDataChanged([]);

      expect(checker.evaluate(trigger), isFalse);
    });
  });
}
