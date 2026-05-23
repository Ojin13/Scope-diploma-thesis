part of 'inventory_bloc.dart';

@freezed
sealed class InventoryBlocEvent with _$InventoryBlocEvent {
  const factory InventoryBlocEvent.watchInventory() = _WatchInventory;
  const factory InventoryBlocEvent.retryWatch() = _RetryWatch;
  const factory InventoryBlocEvent.removeConfirmed({
    required String itemId,
    required String itemName,
  }) = _RemoveConfirmed;
  const factory InventoryBlocEvent.sellConfirmed({
    required String itemId,
    required String itemName,
    required int sellPrice,
  }) = _SellConfirmed;
}
