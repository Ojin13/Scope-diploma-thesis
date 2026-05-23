import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_entry_dto.freezed.dart';
part 'inventory_entry_dto.g.dart';

@freezed
abstract class InventoryEntryDto with _$InventoryEntryDto {
  const factory InventoryEntryDto({
    required String id,
    required String itemId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _InventoryEntryDto;

  factory InventoryEntryDto.fromJson(Map<String, Object?> json) =>
      _$InventoryEntryDtoFromJson(json);
}
