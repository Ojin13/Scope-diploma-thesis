part of 'dungeon_detail_bloc.dart';

@freezed
sealed class DungeonDetailEvent with _$DungeonDetailEvent {
  const factory DungeonDetailEvent.initialize({
    required String dungeonId,
    required String goalId,
  }) = _Initialize;

  const factory DungeonDetailEvent.loadPremadeHabitNames(
    List<String> premadeHabitIds,
  ) = _LoadPremadeHabitNames;

  const factory DungeonDetailEvent.loadRecommendedLevel(
    String dungeonId,
  ) = _LoadRecommendedLevel;
}
