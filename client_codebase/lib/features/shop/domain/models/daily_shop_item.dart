import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/uuid_util.dart';

part 'daily_shop_item.freezed.dart';

@freezed
abstract class DailyShopItem with _$DailyShopItem implements BaseModel {
  factory DailyShopItem({
    required String id,
    required String name,
    required String description,
    required String imagePath,
    required ItemType itemType,
    required int itemLevel,
    required ItemRarity rarity,
    required Map<GameStatKey, int> baseStats,
    required Map<GameStatKey, int> bonusStats,
    required int buyPrice,
    required String templateId,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _DailyShopItem;

  DailyShopItem._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;

  // 25% of buy price, floored
  int get sellPrice => (buyPrice * 0.25).floor();

  Map<GameStatKey, int> get totalStats {
    final merged = Map<GameStatKey, int>.from(baseStats);
    for (final entry in bonusStats.entries) {
      merged[entry.key] = (merged[entry.key] ?? 0) + entry.value;
    }
    return merged;
  }

  // fresh uuid so the owned copy has its own identity
  ItemInstance toItemInstance() {
    return ItemInstance(
      id: createUuid(),
      name: name,
      description: description,
      imagePath: imagePath,
      itemType: itemType,
      itemLevel: itemLevel,
      rarity: rarity,
      baseStats: baseStats,
      bonusStats: bonusStats,
      buyPrice: buyPrice,
      isDeleted: false,
    );
  }
}
