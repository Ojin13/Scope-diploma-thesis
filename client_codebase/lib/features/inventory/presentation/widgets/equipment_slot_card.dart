import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/widgets/item_image_with_fallback.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_design/scope_design.dart';

class EquipmentSlotCard extends StatelessWidget {
  const EquipmentSlotCard({
    required this.slot,
    super.key,
    this.equippedItem,
    this.onTap,
  });

  final EquipmentSlot slot;
  final EquippedItem? equippedItem;
  final VoidCallback? onTap;

  bool get _isFilled => equippedItem != null;

  @override
  Widget build(BuildContext context) {
    if (_isFilled) {
      return _buildFilledSlot();
    }
    return _buildEmptySlot();
  }

  Widget _buildEmptySlot() {
    return AppContainer(
      width: 100,
      height: 100,
      showBorder: true,
      borderColor: AppColorType.containerDecoration,
      borderWidth: 2,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText.body(
            slot.displayName,
            colorType: AppColorType.textDark,
            fontFamily: AppFontFamily.eightBitDragon,
          ),
        ],
      ),
    );
  }

  Widget _buildFilledSlot() {
    return GestureDetector(
      onTap: onTap,
      child: ItemImageWithFallback(
        rarity: equippedItem!.itemInstance.rarity,
        imagePath: equippedItem!.itemInstance.imagePath,
        imageUrl: equippedItem!.itemInstance.imageUrl,
        size: 100,
      ),
    );
  }
}
