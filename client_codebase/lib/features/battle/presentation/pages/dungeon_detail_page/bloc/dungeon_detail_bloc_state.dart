part of 'dungeon_detail_bloc.dart';

enum DungeonDetailStatus { loading, loaded, error }

@freezed
sealed class DungeonDetailState with _$DungeonDetailState {
  const factory DungeonDetailState({
    @Default(DungeonDetailStatus.loading) DungeonDetailStatus status,

    @Default('') String dungeonName,
    @Default('') String dungeonDescription,
    @Default([]) List<String> requiredPremadeHabitIds,
    @Default({}) Map<String, PremadeHabit> premadeHabits,
    int? recommendedLevel,

    @Default(false) bool isDungeonWon,
    @Default(0) int numberOfAttempts,
  }) = _DungeonDetailState;

  const DungeonDetailState._();
}
