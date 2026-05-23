part of 'premade_habit_list_bloc.dart';

@freezed
sealed class PremadeHabitListBlocEvent with _$PremadeHabitListBlocEvent {
  const factory PremadeHabitListBlocEvent.watchPremadeHabits() =
      _WatchPremadeHabitsEvent;
  const factory PremadeHabitListBlocEvent.updateSearchQuery(String query) =
      _UpdateSearchQueryEvent;
  const factory PremadeHabitListBlocEvent.updateHabitTypeFilter(
    PremadeHabitTypeFilter typeFilter,
  ) = _UpdateHabitTypeFilterEvent;
  const factory PremadeHabitListBlocEvent.updateCategoryFilter(
    HabitCategoryType? category,
  ) = _UpdateCategoryFilterEvent;
  const factory PremadeHabitListBlocEvent.changeSortField(
    PremadeHabitSortField sortField,
  ) = _ChangeSortFieldEvent;
}
