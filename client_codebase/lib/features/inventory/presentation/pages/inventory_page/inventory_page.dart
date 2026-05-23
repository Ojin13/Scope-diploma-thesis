import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/bottom_sheet_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/modals/remove_item_confirm_modal.dart';
import 'package:scope/features/inventory/presentation/models/inventory_item_view_data.dart';
import 'package:scope/features/inventory/presentation/pages/inventory_page/bloc/inventory_bloc.dart';
import 'package:scope/features/inventory/presentation/widgets/item_detail_sheet.dart';
import 'package:scope/features/inventory/presentation/widgets/item_list_card.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<InventoryBloc>()
            ..add(const InventoryBlocEvent.watchInventory()),
      child: BlocBuilder<InventoryBloc, InventoryBlocState>(
        builder: (context, state) {
          return PageRoot(
            title: 'Inventory',
            actions: const [
              Padding(
                padding: EdgeInsetsDirectional.only(end: AppSpacing.md),
                child: GoldAmount(),
              ),
            ],
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, InventoryBlocState state) {
    switch (state.blocStatus) {
      case InventoryBlocStatus.loading:
        return const Center(
          child: AppLoader(loadingMessage: 'Loading inventory...'),
        );
      case InventoryBlocStatus.error:
        return Center(
          child: TryAgainPlaceholder(
            message: 'Failed to load inventory.',
            onTryAgain: () {
              context.read<InventoryBloc>().add(
                const InventoryBlocEvent.retryWatch(),
              );
            },
          ),
        );
      case InventoryBlocStatus.loaded:
        return _buildLoadedBody(context, state);
    }
  }

  Widget _buildLoadedBody(BuildContext context, InventoryBlocState state) {
    return Column(
      children: [
        if (state.items.isEmpty) ...[
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(
                    icon: Icons.inventory_2_outlined,
                    size: 64,
                    color: AppColorType.textLight,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppText.body(
                    'Empty Inventory',
                    fontFamily: AppFontFamily.eightBitDragon,
                    bigBody: true,
                    colorType: AppColorType.textPrimary,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppText.body(
                    'Sounds like a good time for some\ngrinding of quests and dungeons!',
                    colorType: AppColorType.textLight,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ] else ...[
          Expanded(
            child: ListView.separated(
              itemCount: state.items.length,
              padding: const EdgeInsetsGeometry.only(top: AppSpacing.lg),
              separatorBuilder: (context, index) =>
                  const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final item = state.items[index];
                return ItemListCard(
                  imagePath: item.imagePath,
                  imageUrl: item.imageUrl,
                  title: item.name,
                  description: item.description.toInventoryPreview(),
                  itemTypeLabel: item.itemType?.displayName ?? 'Unknown type',
                  rarity: item.rarity,
                  itemLevel: item.itemLevel,
                  actionInProgress: state.inFlightItemIds.contains(item.itemId),
                  onTap: () async {
                    await _openItemDetails(context, item, state);
                  },
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _openItemDetails(
    BuildContext context,
    InventoryItemViewData item,
    InventoryBlocState state,
  ) async {
    await BottomSheetService.showBottomSheet<void>(
      scrollableContent: true,
      sheetExtend: 0.8,
      child: ItemDetailSheet(
        mode: ItemDetailSheetMode.inventory,
        name: item.rarity?.displayNameWithItem(item.name) ?? item.name,
        description: item.description,
        imagePath: item.imagePath,
        imageUrl: item.imageUrl,
        itemTypeLabel: item.itemType?.displayName ?? 'Unknown type',
        rarity: item.rarity ?? ItemRarity.common,
        itemLevel: item.itemLevel ?? 0,
        totalStats: item.totalStats,
        buyPrice: item.buyPrice,
        primaryActionLabel: item.sellPrice > 0
            ? 'Sell for ${item.sellPrice} gold'
            : 'Remove item',
        isPrimaryActionLoading: state.inFlightItemIds.contains(item.itemId),
        onPrimaryActionPressed: (sheetContext) async {
          sheetContext.pop();
          if (item.sellPrice > 0) {
            await _onSellItemTapped(context, item);
          } else {
            await _onRemoveItemTapped(context, item);
          }
        },
      ),
    );
  }

  Future<void> _onSellItemTapped(
    BuildContext context,
    InventoryItemViewData item,
  ) async {
    final confirmed = await RemoveItemConfirmModal.show(
      context: context,
      itemName: item.name,
      confirmLabel: 'Sell for ${item.sellPrice} gold',
    );

    if (!confirmed || !context.mounted) {
      return;
    }

    context.read<InventoryBloc>().add(
      InventoryBlocEvent.sellConfirmed(
        itemId: item.itemId,
        itemName: item.name,
        sellPrice: item.sellPrice,
      ),
    );
  }

  Future<void> _onRemoveItemTapped(
    BuildContext context,
    InventoryItemViewData item,
  ) async {
    final confirmed = await RemoveItemConfirmModal.show(
      context: context,
      itemName: item.name,
    );

    if (!confirmed || !context.mounted) {
      return;
    }

    context.read<InventoryBloc>().add(
      InventoryBlocEvent.removeConfirmed(
        itemId: item.itemId,
        itemName: item.name,
      ),
    );
  }
}
