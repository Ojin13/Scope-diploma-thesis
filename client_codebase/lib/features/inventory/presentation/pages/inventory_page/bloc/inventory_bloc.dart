import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/services/inventory_facade.dart';
import 'package:scope/features/inventory/domain/usecases/dto/remove_inventory_items_dto.dart';
import 'package:scope/features/inventory/domain/usecases/dto/sell_item_dto.dart';
import 'package:scope/features/inventory/presentation/models/inventory_item_view_data.dart';
import 'package:scope_core/scope_core.dart';

part 'inventory_bloc.freezed.dart';
part 'inventory_bloc_event.dart';
part 'inventory_bloc_state.dart';

@injectable
class InventoryBloc extends Bloc<InventoryBlocEvent, InventoryBlocState> {
  InventoryBloc(this._inventoryFacade, this._snackBarService)
    : super(const InventoryBlocState()) {
    on<InventoryBlocEvent>(_onEvent);
  }

  final InventoryFacade _inventoryFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    InventoryBlocEvent event,
    Emitter<InventoryBlocState> emit,
  ) async {
    switch (event) {
      case _WatchInventory():
        await _onWatchInventory(emit);
      case _RetryWatch():
        add(const InventoryBlocEvent.watchInventory());
      case _RemoveConfirmed(:final itemId, :final itemName):
        await _onRemoveConfirmed(
          itemId: itemId,
          itemName: itemName,
          emit: emit,
        );
      case _SellConfirmed(
        :final itemId,
        :final itemName,
        :final sellPrice,
      ):
        await _onSellConfirmed(
          itemId: itemId,
          itemName: itemName,
          sellPrice: sellPrice,
          emit: emit,
        );
    }
  }

  Future<void> _onWatchInventory(Emitter<InventoryBlocState> emit) async {
    emit(state.copyWith(blocStatus: InventoryBlocStatus.loading));

    final inventoryResult = await _inventoryFacade.getAllInventoryEntriesUseCase
        .call(NoParams());
    final itemInstancesResult = await _inventoryFacade
        .getAllItemInstancesUseCase
        .call(NoParams());

    if (inventoryResult is Failure || itemInstancesResult is Failure) {
      emit(state.copyWith(blocStatus: InventoryBlocStatus.error));
      _snackBarService.showSnackBar(
        message: 'Failed to load inventory. Please try again.',
        type: SnackBarType.error,
      );
      return;
    }

    final inventoryStream = inventoryResult.getValue()!;
    final itemInstancesStream = itemInstancesResult.getValue()!;

    await emit.forEach(
      CombineLatestStream.combine2<
        List<InventoryEntry>,
        List<ItemInstance>,
        InventoryBlocState
      >(
        inventoryStream,
        itemInstancesStream,
        (inventoryEntries, itemInstances) {
          final items = _composeItems(inventoryEntries, itemInstances);

          return state.copyWith(
            blocStatus: InventoryBlocStatus.loaded,
            items: items,
          );
        },
      ),
      onData: (newState) => newState,
      onError: (error, stackTrace) {
        _snackBarService.showSnackBar(
          message: 'Failed to watch inventory updates. Please try again.',
          type: SnackBarType.error,
        );
        return state.copyWith(blocStatus: InventoryBlocStatus.error);
      },
    );
  }

  Future<void> _onRemoveConfirmed({
    required String itemId,
    required String itemName,
    required Emitter<InventoryBlocState> emit,
  }) async {
    if (state.inFlightItemIds.contains(itemId)) {
      return;
    }

    final updatedInFlight = <String>{...state.inFlightItemIds, itemId};
    emit(
      state.copyWith(
        inFlightItemIds: updatedInFlight,
        lastActionErrorItemId: null,
      ),
    );

    final result = await _inventoryFacade.removeInventoryItemsUseCase.call(
      RemoveInventoryItemsDto(itemId: itemId),
    );

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Removed $itemName.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to remove item. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(
              InventoryBlocEvent.removeConfirmed(
                itemId: itemId,
                itemName: itemName,
              ),
            );
          },
        );
        emit(state.copyWith(lastActionErrorItemId: itemId));
    }

    final clearedInFlight = <String>{...state.inFlightItemIds}..remove(itemId);
    emit(state.copyWith(inFlightItemIds: clearedInFlight));
  }

  Future<void> _onSellConfirmed({
    required String itemId,
    required String itemName,
    required int sellPrice,
    required Emitter<InventoryBlocState> emit,
  }) async {
    if (state.inFlightItemIds.contains(itemId)) {
      return;
    }

    final updatedInFlight = <String>{...state.inFlightItemIds, itemId};
    emit(
      state.copyWith(
        inFlightItemIds: updatedInFlight,
        lastActionErrorItemId: null,
      ),
    );

    final result = await _inventoryFacade.sellItemUseCase.call(
      SellItemDto(
        itemId: itemId,
        itemName: itemName,
        sellPrice: sellPrice,
      ),
    );

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Sold $itemName for $sellPrice gold.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to sell item. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(
              InventoryBlocEvent.sellConfirmed(
                itemId: itemId,
                itemName: itemName,
                sellPrice: sellPrice,
              ),
            );
          },
        );
        emit(state.copyWith(lastActionErrorItemId: itemId));
    }

    final clearedInFlight = <String>{...state.inFlightItemIds}..remove(itemId);
    emit(state.copyWith(inFlightItemIds: clearedInFlight));
  }

  List<InventoryItemViewData> _composeItems(
    List<InventoryEntry> inventoryEntries,
    List<ItemInstance> itemInstances,
  ) {
    final instancesById = {
      for (final instance in itemInstances)
        if (!instance.isDeleted) instance.id: instance,
    };

    final visibleEntries =
        inventoryEntries.where((entry) => !entry.isDeleted).toList()
          ..sort((a, b) => b.updatedAtUtc.compareTo(a.updatedAtUtc));

    return visibleEntries
        .map(
          (entry) => InventoryItemViewData(
            itemId: entry.itemId,
            updatedAtUtc: entry.updatedAtUtc,
            instance: instancesById[entry.itemId],
          ),
        )
        .toList();
  }
}
