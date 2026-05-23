import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/usecases/crud/equip_item_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/crud/get_all_inventory_entries_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/crud/get_all_item_instances_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/crud/get_equipped_loadout_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/crud/grant_inventory_item_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/crud/remove_inventory_items_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/crud/sell_item_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/crud/unequip_item_usecase.dart';

@injectable
class InventoryFacade {
  InventoryFacade(
    this.getAllInventoryEntriesUseCase,
    this.getAllItemInstancesUseCase,
    this.grantInventoryItemUseCase,
    this.removeInventoryItemsUseCase,
    this.sellItemUseCase,
    this.equipItemUseCase,
    this.unequipItemUseCase,
    this.getEquippedLoadoutUseCase,
  );

  final GetAllInventoryEntriesUseCase getAllInventoryEntriesUseCase;
  final GetAllItemInstancesUseCase getAllItemInstancesUseCase;
  final GrantInventoryItemUseCase grantInventoryItemUseCase;
  final RemoveInventoryItemsUseCase removeInventoryItemsUseCase;
  final SellItemUseCase sellItemUseCase;
  final EquipItemUseCase equipItemUseCase;
  final UnequipItemUseCase unequipItemUseCase;
  final GetEquippedLoadoutUseCase getEquippedLoadoutUseCase;
}
