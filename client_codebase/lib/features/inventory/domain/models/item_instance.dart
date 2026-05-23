import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'item_instance.freezed.dart';

@freezed
abstract class ItemInstance with _$ItemInstance implements BaseModel {
  factory ItemInstance({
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
    required bool isDeleted,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _ItemInstance;
  factory ItemInstance.empty(String id) => ItemInstance(
    id: id,
    name: '',
    description: '',
    imagePath: '',
    itemType: ItemType.consumable,
    itemLevel: 0,
    rarity: ItemRarity.common,
    baseStats: const {},
    bonusStats: const {},
    buyPrice: 0,
    isDeleted: false,
  );

  ItemInstance._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;

  // sell price is 25% of buy price
  int get sellPrice => (buyPrice * 0.25).floor();

  // base + bonus stats combined
  Map<GameStatKey, int> get totalStats {
    final merged = Map<GameStatKey, int>.from(baseStats);
    for (final entry in bonusStats.entries) {
      merged[entry.key] = (merged[entry.key] ?? 0) + entry.value;
    }
    return merged;
  }
}
