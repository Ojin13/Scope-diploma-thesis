part of 'custom_premade_habit_list_bloc.dart';

@freezed
sealed class CustomPremadeHabitListBlocEvent
    with _$CustomPremadeHabitListBlocEvent {
  const factory CustomPremadeHabitListBlocEvent.loadCustomPremadeHabits({
    @Default(false) bool forceRefresh,
  }) = _LoadCustomPremadeHabitsEvent;
  const factory CustomPremadeHabitListBlocEvent.refresh() = _RefreshEvent;
  const factory CustomPremadeHabitListBlocEvent.updateSearchQuery(
    String query,
  ) = _UpdateSearchQueryEvent;
  const factory CustomPremadeHabitListBlocEvent.updateHabitTypeFilter(
    PremadeHabitTypeFilter typeFilter,
  ) = _UpdateHabitTypeFilterEvent;
  const factory CustomPremadeHabitListBlocEvent.updateCategoryFilter(
    HabitCategoryType? category,
  ) = _UpdateCategoryFilterEvent;
  const factory CustomPremadeHabitListBlocEvent.changeSortField(
    PremadeHabitSortField sortField,
  ) = _ChangeSortFieldEvent;
}
