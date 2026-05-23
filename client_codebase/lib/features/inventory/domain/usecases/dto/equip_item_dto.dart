import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';

class EquipItemDto {
  const EquipItemDto({
    required this.slot,
    required this.itemInstanceId,
  });

  final EquipmentSlot slot;
  final String itemInstanceId;
}
