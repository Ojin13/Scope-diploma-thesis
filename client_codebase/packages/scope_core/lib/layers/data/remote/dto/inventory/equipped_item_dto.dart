import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';

part 'equipped_item_dto.freezed.dart';
part 'equipped_item_dto.g.dart';

@freezed
abstract class EquippedItemDto with _$EquippedItemDto {
  const factory EquippedItemDto({
    required String id,
    required EquipmentSlot slot,
    required String itemInstanceId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _EquippedItemDto;

  factory EquippedItemDto.fromJson(Map<String, Object?> json) =>
      _$EquippedItemDtoFromJson(json);
}
