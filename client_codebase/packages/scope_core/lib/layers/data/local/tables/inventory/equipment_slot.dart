import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';

enum EquipmentSlot {
  weapon,
  helmet,
  armor,
  gloves,
  shoes,
  ring,
  necklace,
  belt,
}

extension EquipmentSlotX on EquipmentSlot {
  static EquipmentSlot? fromItemType(ItemType itemType) {
    switch (itemType) {
      case ItemType.weapon:
        return EquipmentSlot.weapon;
      case ItemType.helmet:
        return EquipmentSlot.helmet;
      case ItemType.armor:
        return EquipmentSlot.armor;
      case ItemType.gloves:
        return EquipmentSlot.gloves;
      case ItemType.shoes:
        return EquipmentSlot.shoes;
      case ItemType.ring:
        return EquipmentSlot.ring;
      case ItemType.necklace:
        return EquipmentSlot.necklace;
      case ItemType.belt:
        return EquipmentSlot.belt;
      case ItemType.consumable:
        return null;
    }
  }

  ItemType get toItemType {
    switch (this) {
      case EquipmentSlot.weapon:
        return ItemType.weapon;
      case EquipmentSlot.helmet:
        return ItemType.helmet;
      case EquipmentSlot.armor:
        return ItemType.armor;
      case EquipmentSlot.gloves:
        return ItemType.gloves;
      case EquipmentSlot.shoes:
        return ItemType.shoes;
      case EquipmentSlot.ring:
        return ItemType.ring;
      case EquipmentSlot.necklace:
        return ItemType.necklace;
      case EquipmentSlot.belt:
        return ItemType.belt;
    }
  }
}
