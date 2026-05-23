part of 'custom_premade_habit_list_bloc.dart';

enum CustomPremadeHabitListBlocStatus { loading, loaded, error }

@freezed
sealed class CustomPremadeHabitListBlocState
    with _$CustomPremadeHabitListBlocState {
  const factory CustomPremadeHabitListBlocState({
    @Default(CustomPremadeHabitListBlocStatus.loading)
    CustomPremadeHabitListBlocStatus blocStatus,
    @Default([]) List<CustomPremadeHabitDto> customHabits,
    @Default([]) List<CustomPremadeHabitDto> filteredHabits,
    @Default('') String searchQuery,
    @Default({}) Map<String, Habit?> existingHabitsMap,
    @Default(PremadeHabitTypeFilter.all) PremadeHabitTypeFilter habitTypeFilter,
    HabitCategoryType? selectedCategory,
    @Default(PremadeHabitSortField.popularity) PremadeHabitSortField sortField,
  }) = _CustomPremadeHabitListBlocState;
}
