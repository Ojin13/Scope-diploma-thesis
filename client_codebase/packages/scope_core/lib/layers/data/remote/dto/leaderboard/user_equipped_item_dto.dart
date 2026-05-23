import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';

part 'user_equipped_item_dto.freezed.dart';
part 'user_equipped_item_dto.g.dart';

@freezed
abstract class UserEquippedItemDto with _$UserEquippedItemDto {
  const factory UserEquippedItemDto({
    required String id,
    required EquipmentSlot slot,
    required String itemInstanceId,
    required String itemName,
    required String itemDescription,
    required String imagePath,
    required ItemType itemType,
    required ItemRarity rarity,
    required int itemLevel,
    required int buyPrice,
    required String baseStats,
    required String bonusStats,
    String? imageUrl,
  }) = _UserEquippedItemDto;

  factory UserEquippedItemDto.fromJson(Map<String, Object?> json) =>
      _$UserEquippedItemDtoFromJson(json);
}
