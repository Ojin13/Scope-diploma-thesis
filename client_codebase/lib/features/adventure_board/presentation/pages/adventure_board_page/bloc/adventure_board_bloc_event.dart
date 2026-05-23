part of 'adventure_board_bloc.dart';

@freezed
sealed class AdventureBoardBlocEvent with _$AdventureBoardBlocEvent {
  const factory AdventureBoardBlocEvent.watchQuests() = _WatchQuests;
  const factory AdventureBoardBlocEvent.retryWatch() = _RetryWatch;
  const factory AdventureBoardBlocEvent.activateQuest({
    required AdventureQuest quest,
  }) = _ActivateQuest;
  const factory AdventureBoardBlocEvent.retryQuest({
    required AdventureQuest quest,
  }) = _RetryQuest;
  const factory AdventureBoardBlocEvent.cancelQuest({
    required AdventureQuest quest,
  }) = _CancelQuest;
  const factory AdventureBoardBlocEvent.refreshVisibility() =
      _RefreshVisibility;
}
