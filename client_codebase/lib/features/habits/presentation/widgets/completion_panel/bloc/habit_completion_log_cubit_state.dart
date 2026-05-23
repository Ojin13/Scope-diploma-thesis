part of 'habit_completion_log_cubit.dart';

@freezed
sealed class HabitCompletionLogCubitState with _$HabitCompletionLogCubitState {
  const factory HabitCompletionLogCubitState({
    @Default(0) int cost,
    @Default(0) int currentGold,
    @Default(true) bool canAfford,
  }) = _HabitCompletionLogCubitState;
}
