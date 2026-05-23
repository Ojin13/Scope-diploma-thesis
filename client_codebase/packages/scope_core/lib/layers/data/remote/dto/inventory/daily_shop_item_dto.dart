import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';

part 'daily_shop_item_dto.freezed.dart';
part 'daily_shop_item_dto.g.dart';

@freezed
abstract class DailyShopItemDto with _$DailyShopItemDto {
  const factory DailyShopItemDto({
    required String id,
    required String name,
    required String description,
    required String imagePath,
    required ItemType itemType,
    required String baseStats,
    required String bonusStats,
    required int buyPrice,
    required int itemLevel,
    required ItemRarity rarity,
    required String templateId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _DailyShopItemDto;

  factory DailyShopItemDto.fromJson(Map<String, Object?> json) =>
      _$DailyShopItemDtoFromJson(json);
}
