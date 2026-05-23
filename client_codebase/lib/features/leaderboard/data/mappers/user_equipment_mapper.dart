import 'dart:convert';

import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/layers/data/remote/dto/leaderboard/user_equipment_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/leaderboard/user_equipped_item_dto.dart';

extension UserEquipmentResponseDtoX on UserEquipmentResponseDto {
  UserEquipmentProfile toDomain() {
    return UserEquipmentProfile(
      id: id,
      userName: userName,
      expAmount: expAmount,
      avatarClass: avatarClass,
      profilePictureFilename: profilePictureFilename,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      realLifeStrength: realLifeStrength,
      realLifeIntelligence: realLifeIntelligence,
      realLifeSocial: realLifeSocial,
      realLifeVitality: realLifeVitality,
      realLifeClarity: realLifeClarity,
      realLifeCharisma: realLifeCharisma,
      realLifeWillpower: realLifeWillpower,
      equippedItems: equippedItems.map((item) => item.toDomain()).toList(),
    );
  }
}

extension UserEquippedItemDtoX on UserEquippedItemDto {
  EquippedItem toDomain() {
    return EquippedItem(
      id: id,
      slot: slot,
      itemInstance: ItemInstance(
        id: itemInstanceId,
        name: itemName,
        description: itemDescription,
        imagePath: imagePath,
        imageUrl: imageUrl,
        itemType: itemType,
        itemLevel: itemLevel,
        rarity: rarity,
        baseStats: _decodeStatMap(baseStats),
        bonusStats: _decodeStatMap(bonusStats),
        buyPrice: buyPrice,
        isDeleted: false,
      ),
      isDeleted: false,
    );
  }

  static Map<GameStatKey, int> _decodeStatMap(String rawJson) {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      return {};
    }

    final statMap = <GameStatKey, int>{};
    for (final entry in decoded.entries) {
      final statKey = GameStatKeyX.fromName(entry.key);
      if (statKey != null && entry.value is int) {
        statMap[statKey] = entry.value as int;
      }
    }

    return statMap;
  }
}
