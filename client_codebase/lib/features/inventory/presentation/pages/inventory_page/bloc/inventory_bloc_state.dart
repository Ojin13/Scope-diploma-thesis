part of 'inventory_bloc.dart';

enum InventoryBlocStatus { loading, loaded, error }

@freezed
sealed class InventoryBlocState with _$InventoryBlocState {
  const factory InventoryBlocState({
    @Default(InventoryBlocStatus.loading) InventoryBlocStatus blocStatus,
    @Default([]) List<InventoryItemViewData> items,
    @Default(<String>{}) Set<String> inFlightItemIds,
    String? lastActionErrorItemId,
  }) = _InventoryBlocState;
}
