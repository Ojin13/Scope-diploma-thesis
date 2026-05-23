import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/services/inventory_facade.dart';
import 'package:scope/features/inventory/domain/usecases/dto/equip_item_dto.dart';
import 'package:scope/features/inventory/domain/usecases/dto/unequip_item_dto.dart';
import 'package:scope/features/inventory/presentation/models/inventory_item_view_data.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/scope_core.dart';

part 'equipment_bloc.freezed.dart';
part 'equipment_bloc_event.dart';
part 'equipment_bloc_state.dart';

@injectable
class EquipmentBloc extends Bloc<EquipmentBlocEvent, EquipmentBlocState> {
  EquipmentBloc(this._inventoryFacade, this._snackBarService)
    : super(const EquipmentBlocState()) {
    on<EquipmentBlocEvent>(_onEvent);
  }

  final InventoryFacade _inventoryFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    EquipmentBlocEvent event,
    Emitter<EquipmentBlocState> emit,
  ) async {
    switch (event) {
      case _WatchEquipment():
        await _onWatchEquipment(emit);
      case _EquipItem(:final slot, :final itemInstanceId):
        await _onEquipItem(
          slot: slot,
          itemInstanceId: itemInstanceId,
          emit: emit,
        );
      case _UnequipItem(:final slot):
        await _onUnequipItem(slot: slot, emit: emit);
    }
  }

  Future<void> _onWatchEquipment(Emitter<EquipmentBlocState> emit) async {
    emit(state.copyWith(blocStatus: EquipmentBlocStatus.loading));

    final loadoutResult = await _inventoryFacade.getEquippedLoadoutUseCase.call(
      NoParams(),
    );
    final inventoryResult = await _inventoryFacade.getAllInventoryEntriesUseCase
        .call(NoParams());
    final instancesResult = await _inventoryFacade.getAllItemInstancesUseCase
        .call(NoParams());

    if (loadoutResult is Failure ||
        inventoryResult is Failure ||
        instancesResult is Failure) {
      emit(state.copyWith(blocStatus: EquipmentBlocStatus.error));
      _snackBarService.showSnackBar(
        message: 'Failed to load equipment. Please try again.',
        type: SnackBarType.error,
      );
      return;
    }

    final loadoutStream = loadoutResult.getValue()!;
    final inventoryStream = inventoryResult.getValue()!;
    final instancesStream = instancesResult.getValue()!;

    await emit.forEach(
      CombineLatestStream.combine3<
        List<EquippedItem>,
        List<InventoryEntry>,
        List<ItemInstance>,
        EquipmentBlocState
      >(
        loadoutStream,
        inventoryStream,
        instancesStream,
        (loadout, inventoryEntries, itemInstances) {
          final items = _composeItems(inventoryEntries, itemInstances);

          return state.copyWith(
            blocStatus: EquipmentBlocStatus.loaded,
            loadout: loadout.where((item) => !item.isDeleted).toList(),
            inventory: items,
          );
        },
      ),
      onData: (newState) => newState,
      onError: (error, stackTrace) {
        _snackBarService.showSnackBar(
          message: 'Failed to watch equipment updates. Please try again.',
          type: SnackBarType.error,
        );
        return state.copyWith(blocStatus: EquipmentBlocStatus.error);
      },
    );
  }

  Future<void> _onEquipItem({
    required EquipmentSlot slot,
    required String itemInstanceId,
    required Emitter<EquipmentBlocState> emit,
  }) async {
    if (state.inFlightItemIds.contains(itemInstanceId)) {
      return;
    }

    final updatedInFlight = <String>{
      ...state.inFlightItemIds,
      itemInstanceId,
    };
    emit(state.copyWith(inFlightItemIds: updatedInFlight));

    final result = await _inventoryFacade.equipItemUseCase.call(
      EquipItemDto(slot: slot, itemInstanceId: itemInstanceId),
    );

    switch (result) {
      case Success():
        break;
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to equip item. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(
              EquipmentBlocEvent.equipItem(
                slot: slot,
                itemInstanceId: itemInstanceId,
              ),
            );
          },
        );
    }

    final clearedInFlight = <String>{...state.inFlightItemIds}
      ..remove(itemInstanceId);
    emit(state.copyWith(inFlightItemIds: clearedInFlight));
  }

  Future<void> _onUnequipItem({
    required EquipmentSlot slot,
    required Emitter<EquipmentBlocState> emit,
  }) async {
    final slotKey = slot.name;
    if (state.inFlightItemIds.contains(slotKey)) {
      return;
    }

    final updatedInFlight = <String>{...state.inFlightItemIds, slotKey};
    emit(state.copyWith(inFlightItemIds: updatedInFlight));

    final result = await _inventoryFacade.unequipItemUseCase.call(
      UnequipItemDto(slot: slot),
    );

    switch (result) {
      case Success():
        break;
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to unequip item. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(EquipmentBlocEvent.unequipItem(slot: slot));
          },
        );
    }

    final clearedInFlight = <String>{...state.inFlightItemIds}..remove(slotKey);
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
