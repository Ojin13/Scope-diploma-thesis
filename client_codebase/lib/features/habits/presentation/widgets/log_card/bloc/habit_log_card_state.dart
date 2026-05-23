part of 'habit_log_card_cubit.dart';

@freezed
sealed class HabitLogCardState with _$HabitLogCardState {
  const factory HabitLogCardState.view() = _View;
  const factory HabitLogCardState.edit() = _Edit;
}
