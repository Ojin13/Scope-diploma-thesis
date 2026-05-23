part of 'shop_bloc.dart';

enum ShopBlocStatus { loading, loaded, error }

@freezed
sealed class ShopBlocState with _$ShopBlocState {
  const factory ShopBlocState({
    @Default(ShopBlocStatus.loading) ShopBlocStatus blocStatus,
    @Default([]) List<ShopItemViewData> items,
    @Default(<String>{}) Set<String> inFlightItemIds,
    @Default(false) bool isRerolling,
    String? lastActionErrorItemId,
    DateTime? nextRefreshTime,
  }) = _ShopBlocState;
}
