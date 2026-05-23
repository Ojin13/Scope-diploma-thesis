part of 'premade_habit_list_bloc.dart';

enum PremadeHabitListBlocStatus { loading, loaded, error }

@freezed
sealed class PremadeHabitListBlocState with _$PremadeHabitListBlocState {
  const factory PremadeHabitListBlocState({
    @Default(PremadeHabitListBlocStatus.loading)
    PremadeHabitListBlocStatus blocStatus,
    @Default([]) List<PremadeHabit> premadeHabits,
    @Default([]) List<PremadeHabit> filteredHabits,
    @Default('') String searchQuery,
    @Default({}) Map<String, Habit?> existingHabitsMap,
    @Default(PremadeHabitTypeFilter.all) PremadeHabitTypeFilter habitTypeFilter,
    HabitCategoryType? selectedCategory,
    @Default(PremadeHabitSortField.popularity) PremadeHabitSortField sortField,
  }) = _PremadeHabitListBlocState;
}
