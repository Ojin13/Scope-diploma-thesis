import 'package:flutter/material.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/models/inventory_item_view_data.dart';
import 'package:scope/features/inventory/presentation/widgets/item_list_card.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class SlotSelectionSheet extends StatelessWidget {
  const SlotSelectionSheet({
    required this.slot,
    required this.availableItems,
    required this.onEquipItem,
    required this.onUnequipItem,
    required this.inFlightItemIds,
    super.key,
    this.currentItem,
  });

  final EquipmentSlot slot;
  final EquippedItem? currentItem;
  final List<InventoryItemViewData> availableItems;
  final void Function(String itemInstanceId) onEquipItem;
  final VoidCallback onUnequipItem;
  final Set<String> inFlightItemIds;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.title(
          slot.displayName,
          boldText: true,
          fontFamily: AppFontFamily.eightBitDragon,
        ),
        const SizedBox(height: AppSpacing.md),
        _buildCurrentItemSection(),
        if (availableItems.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          const Divider(),
          const SizedBox(height: AppSpacing.md),
          AppText.medium(
            'Available Items for the slot',
            boldText: true,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          ...availableItems.map(_buildCandidateItem),
        ] else ...[
          Center(
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.xl),
                const AppIcon(
                  icon: Icons.inbox_rounded,
                  size: 48,
                  color: AppColorType.textLight,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppText.body(
                  'No items available for this slot',
                  colorType: AppColorType.textLight,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCurrentItemSection() {
    final instance = currentItem?.itemInstance;
    final isInFlight = inFlightItemIds.contains(currentItem?.slot.name);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.medium(
          'Currently Equipped',
          colorType: AppColorType.textLight,
          boldText: true,
        ),
        const SizedBox(height: AppSpacing.md),

        if (instance == null) ...[
          AppContainer(
            backgroundColor: AppColorType.inputColor,
            showBorder: true,
            useDashedBorder: true,
            borderColor: AppColorType.containerDecoration,
            padding: const EdgeInsets.all(AppSpacing.mdx),
            child: Center(
              child: AppText.body(
                'No item equipped in this slot',
                colorType: AppColorType.textLight,
              ),
            ),
          ),
        ] else ...[
          ItemListCard(
            imagePath: instance.imagePath,
            imageUrl: instance.imageUrl,
            title: instance.name,
            description: instance.description,
            itemTypeLabel: instance.itemType.displayName,
            rarity: instance.rarity,
            itemLevel: instance.itemLevel,
          ),
          const SizedBox(height: AppSpacing.sm),

          AppButton.largePrimary(
            text: 'Unequip',
            fullWidth: true,
            isLoading: isInFlight,
            backgroundColor: AppColorType.errorTransparent,
            textColor: AppColorType.errorLight,
            iconColor: AppColorType.errorLight,
            onPressed: onUnequipItem,
          ),
        ],
      ],
    );
  }

  Widget _buildCandidateItem(InventoryItemViewData item) {
    final isInFlight = inFlightItemIds.contains(item.itemId);
    final currentStats = currentItem?.itemInstance.totalStats ?? {};
    final statDeltas = _computeStatDeltas(item.totalStats, currentStats);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ItemListCard(
        imagePath: item.imagePath,
        imageUrl: item.imageUrl,
        title: item.name,
        description: item.description,
        itemTypeLabel: item.itemType?.displayName ?? '',
        rarity: item.rarity,
        itemLevel: item.itemLevel,
        actionInProgress: isInFlight,
        statDeltas: statDeltas,
        onTap: isInFlight ? null : () => onEquipItem(item.itemId),
      ),
    );
  }

  Map<GameStatKey, int> _computeStatDeltas(
    Map<GameStatKey, int> candidateStats,
    Map<GameStatKey, int> currentStats,
  ) {
    final allKeys = <GameStatKey>{
      ...candidateStats.keys,
      ...currentStats.keys,
    };

    return {
      for (final key in allKeys)
        key: (candidateStats[key] ?? 0) - (currentStats[key] ?? 0),
    };
  }
}
