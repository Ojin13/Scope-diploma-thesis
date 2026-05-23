part of 'habit_log_list_bloc.dart';

enum HabitLogListBlocStatus { loading, loaded, error }

enum LogSortOrder { newestFirst, oldestFirst }

@freezed
sealed class HabitLogListBlocState with _$HabitLogListBlocState {
  const factory HabitLogListBlocState({
    @Default(HabitLogListBlocStatus.loading) HabitLogListBlocStatus blocStatus,
    Habit? habit,
    @Default([]) List<HabitCompletionLog> completionLogs,
    @Default(LogSortOrder.newestFirst) LogSortOrder sortOrder,
    @Default('') String searchQuery,
    @Default(false) bool hasAnyLogs,
  }) = _HabitLogListBlocState;
}
