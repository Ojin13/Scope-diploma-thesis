import 'dart:convert';

import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/items/item_instance_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class ItemInstanceMapper {
  static Future<ItemInstance> toDomain(
    ItemInstancesTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<ItemInstancesTableData> toEntity(
    ItemInstance domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static ItemInstanceDto toDto(ItemInstance domain) {
    return ItemInstanceDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      imagePath: domain.imagePath,
      imageUrl: domain.imageUrl,
      itemType: domain.itemType,
      baseStats: _encodeStrictStatMap(domain.baseStats),
      bonusStats: _encodeStrictStatMap(domain.bonusStats),
      buyPrice: domain.buyPrice,
      itemLevel: domain.itemLevel,
      rarity: domain.rarity,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static ItemInstance fromDto(ItemInstanceDto dto) {
    return ItemInstance(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      imagePath: dto.imagePath,
      imageUrl: dto.imageUrl,
      itemType: dto.itemType,
      baseStats: _decodeStrictStatMap(dto.baseStats),
      bonusStats: _decodeStrictStatMap(dto.bonusStats),
      buyPrice: dto.buyPrice,
      itemLevel: dto.itemLevel,
      rarity: dto.rarity,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
      isDeleted: dto.isDeleted,
    );
  }

  static Map<GameStatKey, int> _decodeStrictStatMap(String rawJson) {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException(
        'Stat map must be a JSON object with string keys and int values',
      );
    }

    final statMap = <GameStatKey, int>{};
    for (final entry in decoded.entries) {
      final statKey = GameStatKeyX.fromName(entry.key);
      if (statKey == null) {
        throw FormatException('Unsupported stat key: ${entry.key}');
      }

      final rawValue = entry.value;
      if (rawValue is! int) {
        throw FormatException(
          'Stat value for "${entry.key}" must be an int, got ${rawValue.runtimeType}',
        );
      }

      statMap[statKey] = rawValue;
    }

    return statMap;
  }

  static String _encodeStrictStatMap(Map<GameStatKey, int> statMap) {
    return jsonEncode({
      for (final entry in statMap.entries) entry.key.name: entry.value,
    });
  }
}

extension ItemInstancesTableDataX on ItemInstancesTableData {
  ItemInstance toDomain() {
    return ItemInstance(
      id: id,
      name: name,
      description: description,
      imagePath: imagePath,
      imageUrl: imageUrl,
      itemType: itemType,
      baseStats: ItemInstanceMapper._decodeStrictStatMap(baseStats),
      bonusStats: ItemInstanceMapper._decodeStrictStatMap(bonusStats),
      buyPrice: buyPrice,
      itemLevel: itemLevel,
      rarity: rarity,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension ItemInstanceX on ItemInstance {
  ItemInstancesTableData toEntity({bool needsSync = true}) {
    return ItemInstancesTableData(
      id: id,
      name: name,
      description: description,
      imagePath: imagePath,
      imageUrl: imageUrl,
      itemType: itemType,
      baseStats: ItemInstanceMapper._encodeStrictStatMap(baseStats),
      bonusStats: ItemInstanceMapper._encodeStrictStatMap(bonusStats),
      buyPrice: buyPrice,
      itemLevel: itemLevel,
      rarity: rarity,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
