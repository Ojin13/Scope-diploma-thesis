import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/presentation/widgets/equipment_slot_card.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_design/scope_design.dart';

class PaperDollLayout extends StatelessWidget {
  const PaperDollLayout({
    required this.equippedItems,
    required this.centerWidget,
    super.key,
    this.onSlotTapped,
  });

  final List<EquippedItem> equippedItems;
  final Widget centerWidget;
  final void Function(EquipmentSlot slot)? onSlotTapped;

  static const List<EquipmentSlot> _leftSlots = [
    EquipmentSlot.helmet,
    EquipmentSlot.armor,
    EquipmentSlot.weapon,
    EquipmentSlot.shoes,
  ];

  static const List<EquipmentSlot> _rightSlots = [
    EquipmentSlot.necklace,
    EquipmentSlot.gloves,
    EquipmentSlot.ring,
    EquipmentSlot.belt,
  ];

  @override
  Widget build(BuildContext context) {
    final itemsBySlot = {
      for (final item in equippedItems) item.slot: item,
    };

    return Row(
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: _leftSlots
              .map(
                (slot) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: EquipmentSlotCard(
                    slot: slot,
                    equippedItem: itemsBySlot[slot],
                    onTap: onSlotTapped != null
                        ? () => onSlotTapped!(slot)
                        : null,
                  ),
                ),
              )
              .toList(),
        ),
        Expanded(child: centerWidget),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: _rightSlots
              .map(
                (slot) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: EquipmentSlotCard(
                    slot: slot,
                    equippedItem: itemsBySlot[slot],
                    onTap: onSlotTapped != null
                        ? () => onSlotTapped!(slot)
                        : null,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
