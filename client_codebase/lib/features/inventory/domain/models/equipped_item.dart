import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'equipped_item.freezed.dart';

@freezed
abstract class EquippedItem with _$EquippedItem implements BaseModel {
  factory EquippedItem({
    required String id,
    required EquipmentSlot slot,
    required ItemInstance itemInstance,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _EquippedItem;
  EquippedItem._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory EquippedItem.empty(String id) => EquippedItem(
    id: id,
    slot: EquipmentSlot.weapon,
    itemInstance: ItemInstance.empty(''),
    isDeleted: false,
  );

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
