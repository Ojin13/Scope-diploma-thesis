part of 'adventure_board_bloc.dart';

enum AdventureBoardBlocStatus { loading, loaded, error }

@freezed
sealed class AdventureBoardBlocState with _$AdventureBoardBlocState {
  const factory AdventureBoardBlocState({
    @Default(AdventureBoardBlocStatus.loading)
    AdventureBoardBlocStatus blocStatus,
    @Default([]) List<AdventureQuestViewData> quests,
    @Default(0) int availableActivations,
    @Default(<String>{}) Set<String> inFlightQuestIds,
  }) = _AdventureBoardBlocState;
}
