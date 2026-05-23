import 'dart:convert';

import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/daily_shop_item_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class DailyShopItemMapper {
  static Future<DailyShopItem> toDomain(
    DailyShopItemsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<DailyShopItemsTableData> toEntity(
    DailyShopItem domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static DailyShopItemDto toDto(DailyShopItem domain) {
    return DailyShopItemDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      imagePath: domain.imagePath,
      itemType: domain.itemType,
      baseStats: _encodeStrictStatMap(domain.baseStats),
      bonusStats: _encodeStrictStatMap(domain.bonusStats),
      buyPrice: domain.buyPrice,
      itemLevel: domain.itemLevel,
      rarity: domain.rarity,
      templateId: domain.templateId,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
    );
  }

  static DailyShopItem fromDto(DailyShopItemDto dto) {
    return DailyShopItem(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      imagePath: dto.imagePath,
      itemType: dto.itemType,
      baseStats: _decodeStrictStatMap(dto.baseStats),
      bonusStats: _decodeStrictStatMap(dto.bonusStats),
      buyPrice: dto.buyPrice,
      itemLevel: dto.itemLevel,
      rarity: dto.rarity,
      templateId: dto.templateId,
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

extension DailyShopItemsTableDataX on DailyShopItemsTableData {
  DailyShopItem toDomain() {
    return DailyShopItem(
      id: id,
      name: name,
      description: description,
      imagePath: imagePath,
      itemType: itemType,
      baseStats: DailyShopItemMapper._decodeStrictStatMap(baseStats),
      bonusStats: DailyShopItemMapper._decodeStrictStatMap(bonusStats),
      buyPrice: buyPrice,
      itemLevel: itemLevel,
      rarity: rarity,
      templateId: templateId,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension DailyShopItemX on DailyShopItem {
  DailyShopItemsTableData toEntity({bool needsSync = true}) {
    return DailyShopItemsTableData(
      id: id,
      name: name,
      description: description,
      imagePath: imagePath,
      itemType: itemType,
      baseStats: DailyShopItemMapper._encodeStrictStatMap(baseStats),
      bonusStats: DailyShopItemMapper._encodeStrictStatMap(bonusStats),
      buyPrice: buyPrice,
      itemLevel: itemLevel,
      rarity: rarity,
      templateId: templateId,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
