import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';

part 'item_instance_dto.freezed.dart';
part 'item_instance_dto.g.dart';

@freezed
abstract class ItemInstanceDto with _$ItemInstanceDto {
  const factory ItemInstanceDto({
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
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? imageUrl,
  }) = _ItemInstanceDto;

  factory ItemInstanceDto.fromJson(Map<String, Object?> json) =>
      _$ItemInstanceDtoFromJson(json);
}
