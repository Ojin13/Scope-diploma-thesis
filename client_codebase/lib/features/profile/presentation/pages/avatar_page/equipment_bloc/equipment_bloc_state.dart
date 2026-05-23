part of 'equipment_bloc.dart';

enum EquipmentBlocStatus { initial, loading, loaded, error }

@freezed
sealed class EquipmentBlocState with _$EquipmentBlocState {
  const factory EquipmentBlocState({
    @Default(EquipmentBlocStatus.initial) EquipmentBlocStatus blocStatus,
    @Default([]) List<EquippedItem> loadout,
    @Default([]) List<InventoryItemViewData> inventory,
    @Default(<String>{}) Set<String> inFlightItemIds,
  }) = _EquipmentBlocState;
}
