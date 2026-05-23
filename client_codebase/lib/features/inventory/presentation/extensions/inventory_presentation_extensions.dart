import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';
import 'package:scope_design/colors/app_colors.dart';

extension ItemTypePresentationX on ItemType {
  String get displayName {
    switch (this) {
      case ItemType.consumable:
        return 'Consumable';
      case ItemType.weapon:
        return 'Weapon';
      case ItemType.helmet:
        return 'Helmet';
      case ItemType.shoes:
        return 'Shoes';
      case ItemType.ring:
        return 'Ring';
      case ItemType.armor:
        return 'Armor';
      case ItemType.gloves:
        return 'Gloves';
      case ItemType.necklace:
        return 'Necklace';
      case ItemType.belt:
        return 'Belt';
    }
  }
}

extension ItemRarityPresentationX on ItemRarity {
  String get displayName {
    switch (this) {
      case ItemRarity.common:
        return 'Common';
      case ItemRarity.rare:
        return 'Rare';
      case ItemRarity.epic:
        return 'Epic';
      case ItemRarity.legendary:
        return 'Legendary';
    }
  }

  String displayNameWithItem(String baseName) {
    if (this == ItemRarity.common) return baseName;
    return '$displayName $baseName';
  }

  AppColorType get rarityColor {
    switch (this) {
      case ItemRarity.common:
        return AppColorType.textLight;
      case ItemRarity.rare:
        return AppColorType.secondary;
      case ItemRarity.epic:
        return AppColorType.legendaryItem;
      case ItemRarity.legendary:
        return AppColorType.ternary;
    }
  }
}

extension GameStatKeyPresentationX on GameStatKey {
  // raw speed is shown x7 for visual parity with larger stats
  static const int speedDisplayFactor = 7;

  // raw armor/magic defense is shown x7 for visual parity
  static const int defenseDisplayFactor = 7;

  String get displayName {
    switch (this) {
      case GameStatKey.attackPower:
        return 'Attack Power';
      case GameStatKey.magicPower:
        return 'Magic Power';
      case GameStatKey.armorPoints:
        return 'Physical Armor';
      case GameStatKey.magicDefensePoints:
        return 'Magic Defense';
      case GameStatKey.maxHp:
        return 'Vitality';
      case GameStatKey.speedPoints:
        return 'Speed';
      case GameStatKey.luckPoints:
        return 'Luck';
    }
  }

  IconData get icon {
    switch (this) {
      case GameStatKey.attackPower:
        return Icons.bolt;
      case GameStatKey.magicPower:
        return Icons.auto_awesome_rounded;
      case GameStatKey.armorPoints:
        return Icons.shield_rounded;
      case GameStatKey.magicDefensePoints:
        return Icons.shield_moon_rounded;
      case GameStatKey.maxHp:
        return Icons.favorite_rounded;
      case GameStatKey.speedPoints:
        return Icons.directions_run_rounded;
      case GameStatKey.luckPoints:
        return Icons.casino_rounded;
    }
  }

  int displayValue(int rawValue) {
    switch (this) {
      case GameStatKey.speedPoints:
        return rawValue * speedDisplayFactor;
      case GameStatKey.armorPoints:
      case GameStatKey.magicDefensePoints:
        return rawValue * defenseDisplayFactor;
      case GameStatKey.attackPower:
      case GameStatKey.magicPower:
      case GameStatKey.maxHp:
      case GameStatKey.luckPoints:
        return rawValue;
    }
  }
}

extension EquipmentSlotPresentationX on EquipmentSlot {
  String get displayName {
    switch (this) {
      case EquipmentSlot.weapon:
        return 'Weapon';
      case EquipmentSlot.helmet:
        return 'Helmet';
      case EquipmentSlot.armor:
        return 'Armor';
      case EquipmentSlot.gloves:
        return 'Gloves';
      case EquipmentSlot.shoes:
        return 'Shoes';
      case EquipmentSlot.ring:
        return 'Ring';
      case EquipmentSlot.necklace:
        return 'Necklace';
      case EquipmentSlot.belt:
        return 'Belt';
    }
  }
}

extension IdentityAttributesPresentationX on IdentityAttributes {
  String get displayName {
    switch (this) {
      case IdentityAttributes.armor:
        return 'Physical Armor';
      case IdentityAttributes.strength:
        return 'Strength';
      case IdentityAttributes.intelligence:
        return 'Intelligence';
      case IdentityAttributes.speed:
        return 'Speed';
      case IdentityAttributes.luck:
        return 'Luck';
      case IdentityAttributes.vitality:
        return 'Vitality';
    }
  }

  IconData get icon {
    switch (this) {
      case IdentityAttributes.armor:
        return Icons.shield_rounded;
      case IdentityAttributes.strength:
        return CupertinoIcons.bolt_fill;
      case IdentityAttributes.intelligence:
        return Icons.auto_awesome_rounded;
      case IdentityAttributes.speed:
        return Icons.directions_run_rounded;
      case IdentityAttributes.luck:
        return CupertinoIcons.staroflife;
      case IdentityAttributes.vitality:
        return Icons.favorite_rounded;
    }
  }

  String get description {
    switch (this) {
      case IdentityAttributes.armor:
        return 'Physical damage reduction';
      case IdentityAttributes.strength:
        return 'Physical attack power';
      case IdentityAttributes.intelligence:
        return 'Magic power and defense';
      case IdentityAttributes.speed:
        return 'Chance to dodge attacks';
      case IdentityAttributes.luck:
        return 'Critical hit chance';
      case IdentityAttributes.vitality:
        return 'Maximum health points';
    }
  }
}

extension InventoryStringX on String {
  String toInventoryPreview({int maxChars = 50}) {
    if (length <= maxChars) {
      return this;
    }
    return '${substring(0, maxChars)}...';
  }
}
